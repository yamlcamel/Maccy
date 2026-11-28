import AppKit
import KeyboardShortcuts
import SwiftUI

struct PreviewItemView: View {
  private static let largeTextThreshold = 1_000

  var item: HistoryItemDecorator

  @ViewBuilder
  func previewImage(content: () -> some View) -> some View {
    content()
      .aspectRatio(contentMode: .fit)
      .clipShape(.rect(cornerRadius: 6, style: .continuous))
  }

  @ViewBuilder
  private func metadataRow<Value: View>(
    icon: String,
    label: LocalizedStringKey,
    @ViewBuilder value: () -> Value
  ) -> some View {
    HStack(alignment: .firstTextBaseline, spacing: 6) {
      Image(systemName: icon)
        .font(.system(size: 10, weight: .medium))
        .foregroundStyle(.tertiary)
        .frame(width: 12, alignment: .center)

      Text(label, tableName: "PreviewItemView")
        .foregroundStyle(.secondary)

      Spacer(minLength: 8)

      value()
        .foregroundStyle(.primary)
        .monospacedDigit()
    }
    .font(.system(size: 11))
  }

  var body: some View {
    VStack(alignment: .leading, spacing: 10) {
      Group {
        if item.hasImage {
          AsyncView<NSImage?, _, _>(id: item.id) {
            return await item.asyncGetPreviewImage()
          } content: { image in
            if let image = image {
              previewImage {
                Image(nsImage: image)
                  .resizable()
              }
            } else {
              previewImage {
                ZStack {
                  Color.gray.opacity(0.2)
                    .frame(
                      idealWidth: HistoryItemDecorator.previewImageSize.width,
                      idealHeight: HistoryItemDecorator.previewImageSize.height
                    )
                  Image(systemName: "photo.badge.exclamationmark")
                    .symbolRenderingMode(.multicolor)
                    .frame(alignment: .center)
                }
              }
            }
          } placeholder: {
            previewImage {
              ZStack {
                Color.gray.opacity(0.2)
                  .frame(
                    idealWidth: HistoryItemDecorator.previewImageSize.width,
                    idealHeight: HistoryItemDecorator.previewImageSize.height
                  )
                ProgressView()
                  .frame(alignment: .center)
              }
            }
          }
        } else {
          if item.previewText.byteCount >= Self.largeTextThreshold {
            LargeTextView(text: item.previewText.string)
              .id("textpreview-\(item.id)")
          } else {
            ScrollView {
              Text(item.previewText.string)
                .font(.system(size: 12.5))
                .lineSpacing(2)
                .frame(maxWidth: .infinity, alignment: .leading)
                .textSelection(.enabled)
            }
            .frame(maxWidth: .infinity)
          }
        }
      }
      .padding(10)
      .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
      .background(
        RoundedRectangle(cornerRadius: 8, style: .continuous)
          .fill(Color.primary.opacity(0.04))
      )
      .overlay(
        RoundedRectangle(cornerRadius: 8, style: .continuous)
          .strokeBorder(Color.primary.opacity(0.08), lineWidth: 0.5)
      )

      VStack(alignment: .leading, spacing: 4) {
        if let application = item.application {
          metadataRow(icon: "app.badge", label: "Application") {
            HStack(spacing: 4) {
              AppImageView(
                appImage: item.applicationImage,
                size: NSSize(width: 12, height: 12)
              )
              Text(application)
                .lineLimit(1)
            }
          }
        }

        if item.hasImage, let image = item.item.image {
          metadataRow(icon: "aspectratio", label: "Dimensions") {
            Text("\(Int(image.pixelSize.width))×\(Int(image.pixelSize.height))")
          }
        }

        if item.hasImage, let size = item.imageSize {
          metadataRow(icon: "internaldrive", label: "Size") {
            Text(size)
          }
        }

        metadataRow(icon: "clock", label: "FirstCopyTime") {
          HStack(spacing: 3) {
            Text(item.item.firstCopiedAt, style: .date)
            Text(item.item.firstCopiedAt, style: .time)
          }
        }

        metadataRow(icon: "clock.arrow.circlepath", label: "LastCopyTime") {
          HStack(spacing: 3) {
            Text(item.item.lastCopiedAt, style: .date)
            Text(item.item.lastCopiedAt, style: .time)
          }
        }

        metadataRow(icon: "doc.on.doc", label: "NumberOfCopies") {
          Text(String(item.item.numberOfCopies))
        }
      }
      .padding(.horizontal, 2)
    }
    .controlSize(.small)
  }
}
