# Nola 2.0 — AI Architecture

## Components (modular services, not separate models)
- IntentRouter: classifies incoming messages into categories A-G.
- CompanionEngine: adaptive conversation stages + guidance levels.
- MemoryEngine: curated memory + review/correct/delete.
- ContextRetrievalEngine: builds compact context package per request.
- InsightsEngine: evidence-based pattern recognition.
- IndependenceEngine: six competencies, four stages, evidence records.
- SafetyLayer: urgent/safety prioritization, no withholding critical info.
- AIProvider: Venice API abstraction (existing VeniceClient).

## Persistence
Core Data + UserDefaults. New entities added via migration-safe additions. Existing entities preserved.

## Provider
Venice API `https://api.venice.ai/api/v1/chat/completions`. Key from Keychain (VeniceKeychain). No hardcoded keys.

## Data flow
User message -> IntentRouter -> SafetyLayer -> ContextRetrievalEngine (memory + history + records) -> CompanionEngine prompt -> AIProvider -> response -> MemoryEngine proposals -> IndependenceEngine evidence updates.
