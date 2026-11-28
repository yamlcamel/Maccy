#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PROJECT="${ROOT_DIR}/PostMalone.xcodeproj"
SCHEME="PostMalone"
DERIVED_DATA="${ROOT_DIR}/dist/DerivedData"
DIST_DIR="${ROOT_DIR}/dist"

VERSION="${1:-$(awk '/MARKETING_VERSION = / { gsub(/[; ]/, "", $3); print $3; exit }' "${PROJECT}/project.pbxproj")}"
ARCHIVE_NAME="PostMalone-${VERSION}.app.zip"
ARCHIVE_PATH="${DIST_DIR}/${ARCHIVE_NAME}"

mkdir -p "${DIST_DIR}"
rm -rf "${DERIVED_DATA}" "${ARCHIVE_PATH}"

echo "Building ${SCHEME} ${VERSION} (Release, ad-hoc signed)..."
xcodebuild \
  -project "${PROJECT}" \
  -scheme "${SCHEME}" \
  -configuration Release \
  -derivedDataPath "${DERIVED_DATA}" \
  CODE_SIGN_IDENTITY="-" \
  CODE_SIGN_STYLE=Manual \
  build

APP_PATH="${DERIVED_DATA}/Build/Products/Release/PostMalone.app"
if [[ ! -d "${APP_PATH}" ]]; then
  echo "Error: Built app not found at ${APP_PATH}" >&2
  exit 1
fi

echo "Packaging ${ARCHIVE_PATH}..."
ditto -c -k --sequesterRsrc --keepParent "${APP_PATH}" "${ARCHIVE_PATH}"

SHA256="$(shasum -a 256 "${ARCHIVE_PATH}" | awk '{ print $1 }')"

cat <<EOF

Done! Release artifact ready:
  File:   ${ARCHIVE_PATH}
  SHA256: ${SHA256}

Next steps:
  1. Update Casks/postmalone.rb:
       version "${VERSION}"
       sha256 "${SHA256}"
  2. Upload to GitHub Releases:
       gh release create "v${VERSION}" "${ARCHIVE_PATH}" --title "PostMalone v${VERSION}" --notes "Local release build"
  3. Install on your work Mac:
       brew tap yamlcamel/postmalone https://github.com/yamlcamel/Maccy.git
       brew install --cask --no-quarantine yamlcamel/postmalone/postmalone
EOF
