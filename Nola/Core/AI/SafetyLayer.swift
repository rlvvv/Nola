import Foundation

struct SafetyAssessment {
    let isUrgent: Bool
    let message: String?
}

struct SafetyLayer {
    func assess(_ text: String) -> SafetyAssessment {
        let lower = text.lowercased()
        let urgent = ["suicide", "kill myself", "self-harm", "self harm", "overdose", "emergency", "can't breathe", "heart attack", "i'm going to hurt", "end my life"]
        if urgent.contains(where: { lower.contains($0) }) {
            return .init(isUrgent: true, message: "I'm really sorry you're going through this. You deserve immediate support. Please contact emergency services or a crisis line right away. I can help you think through next steps, but please reach out to a real person now.")
        }
        return .init(isUrgent: false, message: nil)
    }
}
