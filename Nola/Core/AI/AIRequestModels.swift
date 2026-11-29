import Foundation

struct AIContextPackage {
    let intent: String
    let curatedMemories: [String]
    let historySnippets: [String]
    let personalRecords: [String]
    var systemPrompt: String
    var userMessage: String
}

struct AIProviderRequest {
    let model: String
    let messages: [[String: String]]
    let temperature: Double
}

struct AIProviderResponse {
    let content: String
}
