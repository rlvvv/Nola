import Foundation

enum MemoryKind: String, Codable {
    case confirmedFact
    case userReportedExperience
    case aiHypothesis
    case observedPattern
}

struct CuratedMemory: Codable, Identifiable {
    let id: UUID
    var content: String
    var kind: MemoryKind
    var createdAt: Date
    var updatedAt: Date
    var provenance: String?
}

struct MemoryProposal {
    let memory: CuratedMemory
    let reason: String
}

final class MemoryEngine {
    private let storageKey = "nola.memory.curated"
    private let defaults = UserDefaults.standard

    func load() -> [CuratedMemory] {
        guard let data = defaults.data(forKey: storageKey) else { return [] }
        return (try? JSONDecoder().decode([CuratedMemory].self, from: data)) ?? []
    }

    func save(_ memories: [CuratedMemory]) {
        if let data = try? JSONEncoder().encode(memories) {
            defaults.set(data, forKey: storageKey)
        }
    }

    func add(_ memory: CuratedMemory) {
        var all = load()
        all.append(memory)
        save(all)
    }

    func update(_ memory: CuratedMemory) {
        var all = load()
        if let idx = all.firstIndex(where: { $0.id == memory.id }) {
            all[idx] = memory
            save(all)
        }
    }

    func remove(id: UUID) {
        var all = load()
        all.removeAll { $0.id == id }
        save(all)
    }

    // Heuristic retrieval: substring match on content.
    func retrieve(relevantTo query: String, limit: Int = 5) -> [CuratedMemory] {
        let q = query.lowercased()
        let all = load()
        let scored = all.map { m -> (CuratedMemory, Int) in
            let score = m.content.lowercased().split(separator: " ").filter { q.contains($0) }.count
            return (m, score)
        }
        return scored.filter { $0.1 > 0 }.sorted { $0.1 > $1.1 }.prefix(limit).map { $0.0 }
    }
}
