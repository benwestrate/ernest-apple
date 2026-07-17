import Foundation
import Observation

@MainActor
@Observable
final class TriageDashboardModel {
    private static let maximumRecentPreviewCount = 3

    private let dataSource: any TriageDashboardDataSource
    private var hasLoaded = false

    private(set) var state: TriageDashboardState = .loading

    init(dataSource: any TriageDashboardDataSource) {
        self.dataSource = dataSource
    }

    func loadIfNeeded() async {
        guard hasLoaded == false else {
            return
        }

        await load()
    }

    func retry() async {
        await load()
    }

    static func normalizedSummaries(
        from summaries: [TriageCategorySummary]
    ) -> [TriageCategorySummary] {
        let summariesByCategory = Dictionary(
            summaries.map { ($0.category, $0) },
            uniquingKeysWith: { first, _ in first }
        )

        return TriageCategory.allCases.map { category in
            guard let summary = summariesByCategory[category] else {
                return TriageCategorySummary(
                    category: category,
                    count: 0,
                    recentPreviews: []
                )
            }

            let recentPreviews = summary.recentPreviews
                .sorted { lhs, rhs in
                    if lhs.receivedAt == rhs.receivedAt {
                        return lhs.id.rawValue < rhs.id.rawValue
                    }
                    return lhs.receivedAt > rhs.receivedAt
                }
                .prefix(maximumRecentPreviewCount)

            return TriageCategorySummary(
                category: category,
                count: summary.count,
                recentPreviews: Array(recentPreviews)
            )
        }
    }

    private func load() async {
        state = .loading

        do {
            let summaries = try await dataSource.loadCategorySummaries()
            guard Task.isCancelled == false else {
                return
            }
            state = .loaded(Self.normalizedSummaries(from: summaries))
            hasLoaded = true
        } catch is CancellationError {
            return
        } catch {
            state = .failure
            hasLoaded = true
        }
    }
}
