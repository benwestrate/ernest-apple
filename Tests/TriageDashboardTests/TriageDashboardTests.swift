import XCTest

#if canImport(AskErnest)
@testable import AskErnest
#elseif canImport(AskErnestMac)
@testable import AskErnestMac
#endif

final class TriageDashboardTests: XCTestCase {
    func testCanonicalCategoriesUseLockedVocabularyAndOrder() {
        XCTAssertEqual(
            TriageCategory.allCases.map(\.displayName),
            [
                "Your Name",
                "To Respond",
                "Review",
                "Responded",
                "Waiting On",
                "Receipts / Financials",
                "Newsletters"
            ]
        )
        XCTAssertTrue(TriageCategory.yourName.isHighestPriority)
        XCTAssertFalse(TriageCategory.toRespond.isHighestPriority)
    }

    @MainActor
    func testNormalizationSuppliesEveryCategoryAndPreservesCounts() {
        let normalized = TriageDashboardModel.normalizedSummaries(
            from: [
                TriageCategorySummary(
                    category: .review,
                    count: 4,
                    recentPreviews: []
                )
            ]
        )

        XCTAssertEqual(normalized.map(\.category), TriageCategory.allCases)
        XCTAssertEqual(normalized.count, 7)
        XCTAssertEqual(normalized.first { $0.category == .review }?.count, 4)
        XCTAssertEqual(normalized.first { $0.category == .yourName }?.count, 0)
    }

    @MainActor
    func testNormalizationSortsNewestPreviewFirstAndLimitsRowsToThree() {
        let previews = [
            makePreview(id: "oldest", receivedAt: 1),
            makePreview(id: "newest", receivedAt: 4),
            makePreview(id: "second", receivedAt: 3),
            makePreview(id: "third", receivedAt: 2)
        ]
        let normalized = TriageDashboardModel.normalizedSummaries(
            from: [
                TriageCategorySummary(
                    category: .yourName,
                    count: 4,
                    recentPreviews: previews
                )
            ]
        )

        XCTAssertEqual(
            normalized[0].recentPreviews.map(\.id.rawValue),
            ["newest", "second", "third"]
        )
    }

    @MainActor
    func testModelLoadsInjectedPopulatedSummary() async {
        let summary = TriageCategorySummary(
            category: .toRespond,
            count: 2,
            recentPreviews: [makePreview(id: "message-1", receivedAt: 1)]
        )
        let model = TriageDashboardModel(
            dataSource: StubTriageDashboardDataSource(result: .success([summary]))
        )

        await model.loadIfNeeded()

        guard case .loaded(let summaries) = model.state else {
            return XCTFail("Expected the populated dashboard state.")
        }
        XCTAssertEqual(summaries.count, 7)
        XCTAssertEqual(summaries.first { $0.category == .toRespond }?.count, 2)
    }

    @MainActor
    func testEmptyDataSourceLoadsCanonicalZeroCountDashboard() async {
        let model = TriageDashboardModel(dataSource: EmptyTriageDashboardDataSource())

        XCTAssertEqual(model.state, .loading)

        await model.loadIfNeeded()

        guard case .loaded(let summaries) = model.state else {
            return XCTFail("Expected an empty loaded dashboard.")
        }
        XCTAssertEqual(summaries.count, 7)
        XCTAssertFalse(summaries.hasAvailableContent)
        XCTAssertTrue(summaries.allSatisfy { $0.count == 0 })
    }

    @MainActor
    func testFailureIsSanitizedAndRetryCanRecover() async {
        let dataSource = SequencedTriageDashboardDataSource(
            results: [
                .failure(.unavailable),
                .success([
                    TriageCategorySummary(
                        category: .yourName,
                        count: 1,
                        recentPreviews: [makePreview(id: "recovered", receivedAt: 1)]
                    )
                ])
            ]
        )
        let model = TriageDashboardModel(dataSource: dataSource)

        await model.loadIfNeeded()
        XCTAssertEqual(model.state, .failure)

        await model.retry()

        guard case .loaded(let summaries) = model.state else {
            return XCTFail("Expected retry to recover the dashboard.")
        }
        XCTAssertEqual(summaries[0].count, 1)
    }

    @MainActor
    func testLoadedDashboardDoesNotReloadWhenViewTaskRepeats() async {
        let dataSource = SequencedTriageDashboardDataSource(results: [.success([])])
        let model = TriageDashboardModel(dataSource: dataSource)

        await model.loadIfNeeded()
        await model.loadIfNeeded()

        let loadCount = await dataSource.recordedLoadCount()
        XCTAssertEqual(loadCount, 1)
    }

    func testPreviewFallbackAndAccessibilityCopyAreExplicit() {
        let emptyPriority = TriageCategorySummary(
            category: .yourName,
            count: 0,
            recentPreviews: []
        )
        let unavailable = TriageCategorySummary(
            category: .review,
            count: 2,
            recentPreviews: []
        )
        let populated = TriageCategorySummary(
            category: .toRespond,
            count: 1,
            recentPreviews: [makePreview(id: "message-1", receivedAt: 1)]
        )

        XCTAssertEqual(emptyPriority.previewFallbackText, "No recent messages")
        XCTAssertEqual(
            emptyPriority.accessibilityLabel,
            "Your Name, Priority, 0 messages, No recent messages"
        )
        XCTAssertEqual(unavailable.previewFallbackText, "Preview unavailable")
        XCTAssertEqual(
            populated.accessibilityLabel,
            "To Respond, 1 message, Recent: Sender message-1: Subject message-1"
        )
        XCTAssertEqual(GroupedCategorySummaryRow.minimumHeight, 44)
    }

    private func makePreview(id: String, receivedAt: TimeInterval) -> TriageMessagePreview {
        TriageMessagePreview(
            id: MailMessageID(id),
            sender: "Sender \(id)",
            subject: "Subject \(id)",
            receivedAt: Date(timeIntervalSince1970: receivedAt)
        )
    }
}

private enum StubTriageDashboardError: Error, Sendable {
    case unavailable
}

private struct StubTriageDashboardDataSource: TriageDashboardDataSource {
    let result: Result<[TriageCategorySummary], StubTriageDashboardError>

    func loadCategorySummaries() async throws -> [TriageCategorySummary] {
        try result.get()
    }
}

private actor SequencedTriageDashboardDataSource: TriageDashboardDataSource {
    private var results: [Result<[TriageCategorySummary], StubTriageDashboardError>]
    private(set) var loadCount = 0

    init(results: [Result<[TriageCategorySummary], StubTriageDashboardError>]) {
        self.results = results
    }

    func loadCategorySummaries() async throws -> [TriageCategorySummary] {
        loadCount += 1
        guard results.isEmpty == false else {
            throw StubTriageDashboardError.unavailable
        }
        return try results.removeFirst().get()
    }

    func recordedLoadCount() -> Int {
        loadCount
    }
}
