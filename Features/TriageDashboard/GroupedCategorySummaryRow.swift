import SwiftUI

struct GroupedCategorySummaryRow: View {
    static let minimumHeight: CGFloat = 44

    let summary: TriageCategorySummary

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: summary.category.systemImage)
                .font(.title3)
                .foregroundStyle(summary.category.isHighestPriority ? Color.accentColor : Color.secondary)
                .frame(width: 28, height: 28)
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 6) {
                HStack(alignment: .firstTextBaseline, spacing: 8) {
                    Text(summary.category.displayName)
                        .font(.headline)
                        .fontWeight(summary.category.isHighestPriority ? .semibold : .regular)

                    if summary.category.isHighestPriority {
                        Text("Priority")
                            .font(.caption2.weight(.semibold))
                            .foregroundStyle(.tint)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(.tint.opacity(0.12), in: Capsule())
                    }

                    Spacer(minLength: 8)

                    Text(summary.count, format: .number)
                        .font(.caption.weight(.semibold))
                        .monospacedDigit()
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(.secondary.opacity(0.12), in: Capsule())
                }

                if let previewFallbackText = summary.previewFallbackText {
                    Text(previewFallbackText)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                } else {
                    ForEach(summary.recentPreviews) { preview in
                        Text("\(preview.sender): \(preview.subject)")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .lineLimit(1)
                    }
                }
            }
        }
        .padding(.vertical, 8)
        .frame(minHeight: Self.minimumHeight)
        .listRowBackground(
            summary.category.isHighestPriority
                ? Color.accentColor.opacity(0.08)
                : Color.clear
        )
        .accessibilityElement(children: .combine)
        .accessibilityLabel(summary.accessibilityLabel)
        .accessibilityIdentifier("triage.category.\(summary.category.rawValue)")
    }
}
