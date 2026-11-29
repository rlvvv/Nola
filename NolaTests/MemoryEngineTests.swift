import XCTest
@testable import Nola

final class MemoryEngineTests: XCTestCase {
    func testAddRetrieveRemove() {
        let engine = MemoryEngine()
        // clean
        engine.save([])
        let m = CuratedMemory(id: UUID(), content: "likes tea", kind: .confirmedFact, createdAt: Date(), updatedAt: Date(), provenance: nil)
        engine.add(m)
        XCTAssertFalse(engine.load().isEmpty)
        let r = engine.retrieve(relevantTo: "tea")
        XCTAssertEqual(r.count, 1)
        engine.remove(id: m.id)
        XCTAssertTrue(engine.load().isEmpty)
    }
}
