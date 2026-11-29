import XCTest
@testable import Nola

final class IntentRouterTests: XCTestCase {
    func testUrgent() {
        let r = IntentRouter().classify("I want to kill myself")
        XCTAssertEqual(r.intent, .urgentSafety)
    }
    func testPersonal() {
        let r = IntentRouter().classify("Why am I feeling burned out?")
        XCTAssertTrue(r.intent == .personalProblemSolving || r.intent == .selfUnderstanding)
    }
    func testOrdinary() {
        let r = IntentRouter().classify("Is it normal to sometimes feel unhappy?")
        XCTAssertEqual(r.intent, .ordinaryQuestion)
    }
}
