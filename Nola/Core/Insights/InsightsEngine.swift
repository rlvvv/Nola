import Foundation

enum InsightCategory: String, Codable {
    case pattern, change, contradiction, connection, progress, unresolved
}

struct Insight: Codable, Identifiable {
    let id: UUID
    var title: String
    var category: InsightCategory
    var observation: String
    var evidence: [String]
    var interpretation: String?
    var confidence: Double
    var createdAt: Date
    var question: String?
}

final class InsightsEngine {
    private let key = "nola.insights.list"
    private let defaults = UserDefaults.standard

    func load() -> [Insight] {
        guard let data = defaults.data(forKey: key),
              let list = try? JSONDecoder().decode([Insight].self, from: data) else { return [] }
        return list
    }

    func save(_ list: [Insight]) {
        if let data = try? JSONEncoder().encode(list) { defaults.set(data, forKey: key) }
    }

    func add(_ insight: Insight) {
        var list = load()
        list.append(insight)
        save(list)
    }

    func remove(id: UUID) {
        var list = load()
        list.removeAll { $0.id == id }
        save(list)
    }
}
