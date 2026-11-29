import Foundation

enum Competency: String, Codable, CaseIterable {
    case problemIdentification
    case rootCauseReasoning
    case criticalThinking
    case solutionGeneration
    case decisionMaking
    case executionEvaluation
}

enum DevelopmentalStage: Int, Codable {
    case needsSubstantialSupport = 1
    case developing = 2
    case mostlyIndependent = 3
    case consistentlyIndependent = 4
}

struct CompetencyAssessment: Codable {
    var stages: [String: Int] = [:] // competency rawValue -> stage int
    var evidence: [String: [String]] = [:] // competency -> evidence notes
    var lastAssessed: Date?
}

final class IndependenceEngine {
    private let key = "nola.independence.assessment"
    private let defaults = UserDefaults.standard

    func load() -> CompetencyAssessment {
        guard let data = defaults.data(forKey: key),
              let a = try? JSONDecoder().decode(CompetencyAssessment.self, from: data) else {
            return CompetencyAssessment()
        }
        return a
    }

    func save(_ a: CompetencyAssessment) {
        if let data = try? JSONEncoder().encode(a) {
            defaults.set(data, forKey: key)
        }
    }

    func recordEvidence(competency: Competency, note: String) {
        var a = load()
        a.evidence[competency.rawValue, default: []].append(note)
        a.lastAssessed = Date()
        save(a)
    }

    func setStage(competency: Competency, stage: DevelopmentalStage) {
        var a = load()
        a.stages[competency.rawValue] = stage.rawValue
        a.lastAssessed = Date()
        save(a)
    }

    func stage(for competency: Competency) -> DevelopmentalStage {
        let a = load()
        let raw = a.stages[competency.rawValue] ?? 1
        return DevelopmentalStage(rawValue: raw) ?? .needsSubstantialSupport
    }
}
