import Foundation

enum GuidanceLevel: Int, Codable, CaseIterable {
    case guided = 1
    case supported = 2
    case independent = 3
    case autonomous = 4
}

struct CompetencyGuidance: Codable {
    var problemIdentification: GuidanceLevel = .guided
    var rootCauseReasoning: GuidanceLevel = .guided
    var criticalThinking: GuidanceLevel = .guided
    var solutionGeneration: GuidanceLevel = .guided
    var decisionMaking: GuidanceLevel = .guided
    var executionEvaluation: GuidanceLevel = .guided
}

final class CompanionEngine {
    private let key = "nola.companion.guidance"
    private let defaults = UserDefaults.standard

    func loadGuidance() -> CompetencyGuidance {
        guard let data = defaults.data(forKey: key),
              let g = try? JSONDecoder().decode(CompetencyGuidance.self, from: data) else {
            return CompetencyGuidance()
        }
        return g
    }

    func saveGuidance(_ g: CompetencyGuidance) {
        if let data = try? JSONEncoder().encode(g) {
            defaults.set(data, forKey: key)
        }
    }

    // Flexible stages (not mandatory). Returns suggested next stage hint.
    func nextStageHint(conversationTurns: Int) -> String {
        switch conversationTurns {
        case 0...1: return "understand"
        case 2...3: return "investigate"
        case 4...5: return "assumptions"
        case 6...7: return "reasoning"
        default: return "action_or_closure"
        }
    }
}
