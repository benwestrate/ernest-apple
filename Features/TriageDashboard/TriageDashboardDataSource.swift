import Foundation

protocol TriageDashboardDataSource: Sendable {
    func loadCategorySummaries() async throws -> [TriageCategorySummary]
}

struct EmptyTriageDashboardDataSource: TriageDashboardDataSource {
    func loadCategorySummaries() async throws -> [TriageCategorySummary] {
        []
    }
}
