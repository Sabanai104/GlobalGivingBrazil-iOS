//
//  HomeSceneTests.swift
//  GlobalGivingBrazilTests
//

import XCTest
@testable import GlobalGivingBrazil

@MainActor
final class HomeSceneTests: XCTestCase {

    func testLoadFormatsContentForDisplay() throws {
        let scene = HomeScene()

        scene.interactor.load()

        let content = try XCTUnwrap(scene.store.content)
        XCTAssertEqual(content.highlight.eyebrow, "China · Fundo emergencial")
        XCTAssertEqual(normalized(content.highlight.raised), "US$ 412 mil")
        XCTAssertEqual(content.featuredProjects.first?.raised, "US$ 36.120")
        XCTAssertEqual(content.featuredProjects.first?.percentage, "72%")
        XCTAssertEqual(content.nearlyFundedProjects.first?.remaining, "US$ 340")
        XCTAssertEqual(content.steps.map(\.number), [1, 2, 3, 4])
    }

    func testFirstCategoryStartsSelectedAndSelectionMoves() {
        let scene = HomeScene()

        scene.interactor.load()
        XCTAssertEqual(scene.store.chips.filter(\.isSelected).map(\.name), ["Destaques"])

        scene.interactor.selectCategory(.init(categoryID: "education"))
        XCTAssertEqual(scene.store.chips.filter(\.isSelected).map(\.name), ["Educação"])
    }

    func testUnknownCategoryIsIgnored() {
        let scene = HomeScene()
        scene.interactor.load()

        scene.interactor.selectCategory(.init(categoryID: "unknown"))

        XCTAssertEqual(scene.store.chips.filter(\.isSelected).map(\.id), ["featured"])
    }

    func testRouterSwitchesTabs() {
        var selected: [MainTab] = []
        let router = HomeRouter { selected.append($0) }

        router.route(to: .allProjects)
        router.route(to: .buyGiftCard)

        XCTAssertEqual(selected, [.explore, .gifts])
    }

    /// O formatador pode usar espaço não separável entre número e sufixo.
    private func normalized(_ text: String) -> String {
        text.replacingOccurrences(of: "\u{00A0}", with: " ")
    }
}
