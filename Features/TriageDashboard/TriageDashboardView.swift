import SwiftUI

struct TriageDashboardView: View {
    @State private var model: TriageDashboardModel

    init(
        dataSource: any TriageDashboardDataSource = EmptyTriageDashboardDataSource()
    ) {
        _model = State(initialValue: TriageDashboardModel(dataSource: dataSource))
    }

    var body: some View {
        List {
            switch model.state {
            case .loading:
                loadingContent
            case .loaded(let summaries):
                if summaries.hasAvailableContent == false {
                    Section {
                        Label {
                            Text("Your triaged inbox is ready. New messages will appear here after they’re prepared.")
                                .font(.body)
                        } icon: {
                            Image(systemName: "tray")
                                .foregroundStyle(.secondary)
                        }
                        .accessibilityIdentifier("triage.empty")
                    }
                }

                Section("Email GPS") {
                    ForEach(summaries) { summary in
                        GroupedCategorySummaryRow(summary: summary)
                    }
                }
            case .failure:
                failureContent
            }
        }
        #if os(iOS)
        .listStyle(.insetGrouped)
        #else
        .listStyle(.inset)
        #endif
        .task {
            await model.loadIfNeeded()
        }
    }

    private var loadingContent: some View {
        Group {
            Section {
                Label("Preparing your triaged inbox…", systemImage: "tray.full")
                    .foregroundStyle(.secondary)
                    .accessibilityIdentifier("triage.loading")
            }

            Section("Email GPS") {
                ForEach(TriageCategory.allCases) { category in
                    TriageDashboardSkeletonRow(category: category)
                }
            }
        }
    }

    private var failureContent: some View {
        Section {
            VStack(alignment: .leading, spacing: 10) {
                Label("Your triaged inbox could not be prepared.", systemImage: "exclamationmark.circle")
                    .font(.headline)

                Text("Nothing was changed. Try again when you’re ready.")
                    .font(.body)
                    .foregroundStyle(.secondary)

                Button("Try Again") {
                    Task {
                        await model.retry()
                    }
                }
                .buttonStyle(.borderedProminent)
                .accessibilityHint("Attempts to prepare the triaged inbox again.")
            }
            .padding(.vertical, 8)
            .accessibilityIdentifier("triage.failure")
        }
    }
}

private struct TriageDashboardSkeletonRow: View {
    let category: TriageCategory

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: category.systemImage)
                .frame(width: 28, height: 28)

            VStack(alignment: .leading, spacing: 7) {
                Text(category.displayName)
                    .font(.headline)

                Text("Recent message preview")
                    .font(.subheadline)
            }

            Spacer()

            Text("00")
                .font(.caption)
        }
        .padding(.vertical, 8)
        .frame(minHeight: GroupedCategorySummaryRow.minimumHeight)
        .foregroundStyle(.secondary)
        .redacted(reason: .placeholder)
        .accessibilityHidden(true)
    }
}
