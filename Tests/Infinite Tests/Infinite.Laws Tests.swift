import Infinite
import Infinite_Test_Support
import Testing

private struct Countdown: Iterator::Iterator.`Protocol` {
    var left: Int

    mutating func next() -> Int? {
        guard left > 0 else { return nil }
        left -= 1
        return left
    }
}

private struct Ending: Infinite.Enumerable {
    func makeIterator() -> Countdown { Countdown(left: 2) }
}

private struct Stuck: Infinite.Observable {
    let value: Int

    var head: Int { value }

    var tail: Infinite.Repeat<Int> { Infinite.Repeat(value + 1) }

    func makeIterator() -> Countdown { Countdown(left: 8) }
}

@Suite
struct `Infinite.Laws Tests` {
    @Test
    func `the sequences satisfy the laws`() {
        let doubled = Infinite.Iterate(initial: 1) { $0 * 2 }
        #expect(Infinite.Laws.endlessness(doubled, through: 8))
        #expect(Infinite.Laws.endlessness(doubled.map(String.init), through: 8))
        #expect(Infinite.Laws.unfolding(doubled, through: 8))
        #expect(Infinite.Laws.unfolding(Infinite.Repeat(3), through: 0))
    }

    @Test
    func `a sequence that ends or forgets its head breaks the laws`() {
        #expect(!Infinite.Laws.endlessness(Ending(), through: 3))
        #expect(!Infinite.Laws.unfolding(Stuck(value: 1), through: 3))
    }
}
