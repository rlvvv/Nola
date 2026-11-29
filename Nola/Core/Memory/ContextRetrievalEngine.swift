import Foundation

struct ContextRetrievalEngine {
    let memory: MemoryEngine

    func buildPackage(intent: String, userMessage: String, historySnippets: [String] = [], personalRecords: [String] = []) -> AIContextPackage {
        let memories = memory.retrieve(relevantTo: userMessage)
        return AIContextPackage(
            intent: intent,
            curatedMemories: memories.map { "[\($0.kind.rawValue)] \($0.content)" },
            historySnippets: historySnippets,
            personalRecords: personalRecords,
            systemPrompt: "",
            userMessage: userMessage
        )
    }
}
