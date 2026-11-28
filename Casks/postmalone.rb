cask "postmalone" do
  version "2.8.0"
  sha256 "REPLACE_WITH_SHA256_FROM_PACKAGE_RELEASE_SH"

  # Update the repo name below if you rename your GitHub fork from "Maccy"
  url "https://github.com/yamlcamel/Maccy/releases/download/v#{version}/PostMalone-#{version}.app.zip"
  name "PostMalone"
  desc "Local, self-contained macOS clipboard manager"
  homepage "https://github.com/yamlcamel/Maccy"

  depends_on macos: ">= :sonoma"

  app "PostMalone.app"

  uninstall quit: "com.local.postmalone"

  zap trash: [
    "~/Library/Application Support/PostMalone",
    "~/Library/Containers/com.local.postmalone",
    "~/Library/Preferences/com.local.postmalone.plist",
  ]
end
