# NOLA 2.0 — Phase 0 Audit

## Repository state
- Branch: `feature/companion-export-carousel` (active dev). Other branches: `main`, `backup/pre-venice-2026-11-14`, `backup/venice-work-2026-11-14`.
- Working tree has 2 untracked icon PNGs.
- App: native iOS/SwiftUI, min iOS 15, Core Data, Venice API.

## Structure
- `Nola/` app source (App, Core, Features, xcdatamodeld, Resources).
- `NolaTests/` (CoreDataTests only).
- `.github/workflows/build.yml` — builds on every push to any branch, unsigned IPA artifact. No branch-specific release/feed logic.

## AI implementation (in Nola/App/NolaApp.swift)
- `NolaChatStore` (ObservableObject) implements a fixed 7-question daily / 15-question weekly session architecture with UserDefaults persistence. Chat history archived.
- Venice client + Keychain (VeniceKeychain) referenced. Model configurable via `nola.ai.chatModel`, default `VeniceClient.defaultChatModel`.
- No IntentRouter, MemoryEngine, InsightsEngine, IndependenceEngine, SafetyLayer as separate components. Insights screen is placeholder ("Your reflections will appear here"). Progress screen placeholder.
- VeniceSettingsScreen exists.

## Persistence
- Core Data entities: JournalEntry, MoodEntry, MemorableMoment. No AI/memory/competency entities yet.
- PersistenceController shared.

## Distribution
- build.yml triggers on all branches, no release/feed automation, no sidestore branch handling.

## Gaps vs spec
- No intent classification, anti-outsourcing, adaptive guidance, memory, insights evidence, independence competencies, context retrieval, safety layer.
- Fixed 7/15 question architecture must be replaced by adaptive Companion.
- Workflows need branch-specific behavior (dev beta artifact, main stable release + sidestore feed, sidestore no build).

## Plan
Phase 1: create architecture docs. Phase 2: AI foundation (intent router + prompts + safety). Phase 3: memory. Phase 4: companion adaptive. Phase 5: independence. Phase 6: insights. Phase 7: distribution automation. Phase 8: tests. Small incremental changes; preserve data and bundle id.
