import Infinite
import Testing

@Suite struct `Infinite.Enumerable Tests` {
    struct Ending: Infinite.Enumerable {
        struct Iterator: ~Copyable, Iterator::Iterator.`Protocol` {
            var remaining: [Int]

            mutating func next() -> Int? { remaining.popLast() }
        }

        let elements: [Int]

        func makeIterator() -> Iterator { Iterator(remaining: elements.reversed()) }
    }

    @Test func `A prefix of zero elements is empty`() {
        #expect(Infinite.Repeat(7).prefix(0).isEmpty)
    }

    @Test func `A source that ends gives its elements, also for a length past every Int`() {
        let source = Ending(elements: [1, 2, 3])
        #expect(source.prefix(5) == [1, 2, 3])
        #expect(source.prefix(Cardinal(UInt(Int.max) + 1)) == [1, 2, 3])
        #expect(source.prefix(Cardinal(UInt.max)) == [1, 2, 3])
    }

    @Test func `A scan gives its start and one value for each element`() {
        let sums = Ending(elements: [1, 2, 3]).scan(initial: 0) { $0 + $1 }
        #expect(sums.prefix(9) == [0, 1, 3, 6])
    }

    @Test func `A zip ends with the shorter of its two sources`() {
        let short = Ending(elements: [1, 2])
        let numbers = Infinite.Iterate(initial: 10) { $0 + 1 }
        #expect(Infinite.zip(short, numbers).prefix(9).map { [$0.0, $0.1] } == [[1, 10], [2, 11]])
        #expect(Infinite.zip(numbers, short).prefix(9).map { [$0.0, $0.1] } == [[10, 1], [11, 2]])
    }
}
