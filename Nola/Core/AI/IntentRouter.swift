import Foundation

enum NolaIntent: String, CaseIterable {
    case personalProblemSolving = "personal_problem_solving"
    case selfUnderstanding = "self_understanding"
    case generalKnowledge = "general_knowledge"
    case learning = "learning"
    case ordinaryQuestion = "ordinary_question"
    case practicalAssistance = "practical_assistance"
    case urgentSafety = "urgent_safety"
}

struct NolaIntentClassification {
    let intent: NolaIntent
    let confidence: Double
    let rationale: String
}

struct IntentRouter {
    // Keyword/heuristic classifier; can be replaced by model-backed classifier later.
    func classify(_ text: String) -> NolaIntentClassification {
        let lower = text.lowercased()
        // Urgent/safety first
        let urgentKeywords = ["suicide", "kill myself", "self-harm", "overdose", "emergency", "can't breathe", "heart attack"]
        if urgentKeywords.contains(where: { lower.contains($0) }) {
            return .init(intent: .urgentSafety, confidence: 0.9, rationale: "safety keyword detected")
        }
        let personalKeywords = ["why am i", "i keep", "burned out", "burnout", "should i", "what should i do", "i don't know what to do", "feeling"]
        if personalKeywords.contains(where: { lower.contains($0) }) {
            // distinguish self-understanding vs problem-solving
            if lower.contains("why am i") || lower.contains("i keep") || lower.contains("pattern") {
                return .init(intent: .selfUnderstanding, confidence: 0.7, rationale: "self-reflection phrasing")
            }
            return .init(intent: .personalProblemSolving, confidence: 0.7, rationale: "personal problem phrasing")
        }
        let learningKeywords = ["explain", "teach", "how does", "what is", "learn"]
        if learningKeywords.contains(where: { lower.contains($0) }) {
            if lower.hasPrefix("what is ") || lower.hasPrefix("how does ") {
                // could be general knowledge; default general
                return .init(intent: .generalKnowledge, confidence: 0.6, rationale: "definition phrasing")
            }
            return .init(intent: .learning, confidence: 0.6, rationale: "learning phrasing")
        }
        let practicalKeywords = ["how to", "steps", "instructions", "calculate"]
        if practicalKeywords.contains(where: { lower.contains($0) }) {
            return .init(intent: .practicalAssistance, confidence: 0.6, rationale: "practical phrasing")
        }
        // ordinary question fallback
        if text.trimmingCharacters(in: .whitespacesAndNewlines).hasSuffix("?") {
            return .init(intent: .ordinaryQuestion, confidence: 0.5, rationale: "question mark")
        }
        return .init(intent: .ordinaryQuestion, confidence: 0.4, rationale: "default")
    }
}
