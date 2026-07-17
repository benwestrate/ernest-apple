import Foundation

enum TriageCategory: String, CaseIterable, Identifiable, Sendable {
    case yourName
    case toRespond
    case review
    case responded
    case waitingOn
    case receiptsFinancials
    case newsletters

    var id: String {
        rawValue
    }

    var displayName: String {
        switch self {
        case .yourName:
            return "Your Name"
        case .toRespond:
            return "To Respond"
        case .review:
            return "Review"
        case .responded:
            return "Responded"
        case .waitingOn:
            return "Waiting On"
        case .receiptsFinancials:
            return "Receipts / Financials"
        case .newsletters:
            return "Newsletters"
        }
    }

    var systemImage: String {
        switch self {
        case .yourName:
            return "person.crop.circle"
        case .toRespond:
            return "arrowshape.turn.up.left"
        case .review:
            return "doc.text.magnifyingglass"
        case .responded:
            return "checkmark.circle"
        case .waitingOn:
            return "clock"
        case .receiptsFinancials:
            return "creditcard"
        case .newsletters:
            return "newspaper"
        }
    }

    var isHighestPriority: Bool {
        self == .yourName
    }
}

struct TriageMessagePreview: Equatable, Identifiable, Sendable {
    let id: MailMessageID
    let sender: String
    let subject: String
    let receivedAt: Date
}

struct TriageCategorySummary: Equatable, Identifiable, Sendable {
    let category: TriageCategory
    let count: Int
    let recentPreviews: [TriageMessagePreview]

    var id: TriageCategory {
        category
    }

    init(
        category: TriageCategory,
        count: Int,
        recentPreviews: [TriageMessagePreview]
    ) {
        precondition(count >= 0, "Triage category counts cannot be negative.")
        self.category = category
        self.count = count
        self.recentPreviews = recentPreviews
    }

    var previewFallbackText: String? {
        guard recentPreviews.isEmpty else {
            return nil
        }

        return count == 0 ? "No recent messages" : "Preview unavailable"
    }

    var accessibilityLabel: String {
        let countDescription = count == 1 ? "1 message" : "\(count) messages"
        let priorityDescription = category.isHighestPriority ? ", Priority" : ""
        let previewDescription: String

        if let previewFallbackText {
            previewDescription = previewFallbackText
        } else {
            let previews = recentPreviews
                .map { "\($0.sender): \($0.subject)" }
                .joined(separator: "; ")
            previewDescription = "Recent: \(previews)"
        }

        return "\(category.displayName)\(priorityDescription), \(countDescription), \(previewDescription)"
    }
}

enum TriageDashboardState: Equatable, Sendable {
    case loading
    case loaded([TriageCategorySummary])
    case failure
}

extension Array where Element == TriageCategorySummary {
    var hasAvailableContent: Bool {
        contains { $0.count > 0 }
    }
}
