//
//  GameManagerTests.swift
//  PockerTests
//
//  Created by Nikita on 04.01.2026.
//

import Testing
@testable import Pocker

struct GameManagerTests {

    @Test func testPairFromHand() async throws {
        let sut = GameManager()
        let playerHand: [Card] = [
            .init(suit: .clubs, rank: .ace),
            .init(suit: .spades, rank: .jack)
        ]
        let tableHand: [Card] = [
            .init(suit: .hearts, rank: .number(9)),
            .init(suit: .hearts, rank: .number(7)),
            .init(suit: .diamonds, rank: .jack),
            .init(suit: .diamonds, rank: .number(10)),
            .init(suit: .hearts, rank: .king),
        ]

        let expectedCombination: Combination = .pair(
            cards: [
                .init(suit: .clubs, rank: .ace),
                .init(suit: .spades, rank: .jack),
                .init(suit: .diamonds, rank: .jack),
                .init(suit: .diamonds, rank: .number(10)),
                .init(suit: .hearts, rank: .king),
            ]
        )

        let combination = sut.checkCombination(playerHand: playerHand, tableCards: tableHand)

        #expect(combination == expectedCombination)
        #expect(combination.description == expectedCombination.description)
        #expect(combination.cards() == expectedCombination.cards())
    }

    @Test func testPairFromTable() async throws {
        let sut = GameManager()
        let playerHand: [Card] = [
            .init(suit: .clubs, rank: .ace),
            .init(suit: .spades, rank: .number(5))
        ]
        let tableHand: [Card] = [
            .init(suit: .hearts, rank: .number(9)),
            .init(suit: .hearts, rank: .number(7)),
            .init(suit: .diamonds, rank: .jack),
            .init(suit: .diamonds, rank: .number(9)),
            .init(suit: .hearts, rank: .king),
        ]

        let expectedCombination: Combination = .pair(
            cards: [
                .init(suit: .clubs, rank: .ace),
                .init(suit: .hearts, rank: .king),
                .init(suit: .diamonds, rank: .jack),
                .init(suit: .hearts, rank: .number(9)),
                .init(suit: .diamonds, rank: .number(9)),
            ]
        )

        let combination = sut.checkCombination(playerHand: playerHand, tableCards: tableHand)

        #expect(combination == expectedCombination)
        #expect(combination.description == expectedCombination.description)
        #expect(combination.cards() == expectedCombination.cards())
    }

    @Test func testTwoPairFromHand() async throws {
        let sut = GameManager()
        let playerHand: [Card] = [
            .init(suit: .clubs, rank: .ace),
            .init(suit: .spades, rank: .jack)
        ]
        let tableHand: [Card] = [
            .init(suit: .hearts, rank: .number(9)),
            .init(suit: .hearts, rank: .ace),
            .init(suit: .diamonds, rank: .jack),
            .init(suit: .diamonds, rank: .number(10)),
            .init(suit: .hearts, rank: .king),
        ]

        let expectedCombination: Combination = .twoPairs(
            cards: [
                .init(suit: .clubs, rank: .ace),
                .init(suit: .hearts, rank: .ace),
                .init(suit: .spades, rank: .jack),
                .init(suit: .diamonds, rank: .jack),
                .init(suit: .hearts, rank: .king),
            ]
        )

        let combination = sut.checkCombination(playerHand: playerHand, tableCards: tableHand)

        #expect(combination == expectedCombination)
        #expect(combination.description == expectedCombination.description)
        #expect(combination.cards() == expectedCombination.cards())
    }

    @Test func testTwoPairFromTable() async throws {
        let sut = GameManager()
        let playerHand: [Card] = [
            .init(suit: .clubs, rank: .ace),
            .init(suit: .spades, rank: .queen)
        ]
        let tableHand: [Card] = [
            .init(suit: .hearts, rank: .number(9)),
            .init(suit: .clubs, rank: .number(9)),
            .init(suit: .diamonds, rank: .jack),
            .init(suit: .diamonds, rank: .number(10)),
            .init(suit: .hearts, rank: .jack),
        ]

        let expectedCombination: Combination = .twoPairs(
            cards: [
                .init(suit: .clubs, rank: .ace),
                .init(suit: .hearts, rank: .jack),
                .init(suit: .diamonds, rank: .jack),
                .init(suit: .hearts, rank: .number(9)),
                .init(suit: .clubs, rank: .number(9)),
            ]
        )

        let combination = sut.checkCombination(playerHand: playerHand, tableCards: tableHand)

        #expect(combination == expectedCombination)
        #expect(combination.description == expectedCombination.description)
        #expect(combination.cards() == expectedCombination.cards())
    }

    @Test func testTripsFromHand() async throws {
        let sut = GameManager()
        let playerHand: [Card] = [
            .init(suit: .clubs, rank: .ace),
            .init(suit: .spades, rank: .ace)
        ]
        let tableHand: [Card] = [
            .init(suit: .hearts, rank: .number(9)),
            .init(suit: .clubs, rank: .number(8)),
            .init(suit: .diamonds, rank: .ace),
            .init(suit: .diamonds, rank: .number(10)),
            .init(suit: .hearts, rank: .jack),
        ]

        let expectedCombination: Combination = .trips(
            cards: [
                .init(suit: .clubs, rank: .ace),
                .init(suit: .spades, rank: .ace),
                .init(suit: .diamonds, rank: .ace),
                .init(suit: .hearts, rank: .jack),
                .init(suit: .diamonds, rank: .number(10)),
            ]
        )

        let combination = sut.checkCombination(playerHand: playerHand, tableCards: tableHand)

        #expect(combination == expectedCombination)
        #expect(combination.description == expectedCombination.description)
        #expect(combination.cards() == expectedCombination.cards())
    }

    @Test func testTripsFromTable() async throws {
        let sut = GameManager()
        let playerHand: [Card] = [
            .init(suit: .hearts, rank: .number(9)),
            .init(suit: .clubs, rank: .number(8)),
        ]
        let tableHand: [Card] = [
            .init(suit: .clubs, rank: .ace),
            .init(suit: .spades, rank: .ace),
            .init(suit: .diamonds, rank: .ace),
            .init(suit: .diamonds, rank: .number(10)),
            .init(suit: .hearts, rank: .jack),
        ]

        let expectedCombination: Combination = .trips(
            cards: [
                .init(suit: .clubs, rank: .ace),
                .init(suit: .spades, rank: .ace),
                .init(suit: .diamonds, rank: .ace),
                .init(suit: .hearts, rank: .jack),
                .init(suit: .diamonds, rank: .number(10)),
            ]
        )

        let combination = sut.checkCombination(playerHand: playerHand, tableCards: tableHand)

        #expect(combination == expectedCombination)
        #expect(combination.description == expectedCombination.description)
        #expect(combination.cards() == expectedCombination.cards())
    }

    @Test func testStraightFromHand() async throws {
        let sut = GameManager()
        let playerHand: [Card] = [
            .init(suit: .hearts, rank: .number(9)),
            .init(suit: .clubs, rank: .number(8)),
        ]
        let tableHand: [Card] = [
            .init(suit: .diamonds, rank: .number(10)),
            .init(suit: .hearts, rank: .jack),
            .init(suit: .clubs, rank: .queen),
            .init(suit: .spades, rank: .ace),
            .init(suit: .diamonds, rank: .ace),
        ]

        let expectedCombination: Combination = .straight(
            cards: [
                .init(suit: .hearts, rank: .number(9)),
                .init(suit: .clubs, rank: .number(8)),
                .init(suit: .diamonds, rank: .number(10)),
                .init(suit: .hearts, rank: .jack),
                .init(suit: .clubs, rank: .queen),
            ]
        )

        let combination = sut.checkCombination(playerHand: playerHand, tableCards: tableHand)

        #expect(combination == expectedCombination)
        #expect(combination.description == expectedCombination.description)
        #expect(combination.cards() == expectedCombination.cards())
    }
}
