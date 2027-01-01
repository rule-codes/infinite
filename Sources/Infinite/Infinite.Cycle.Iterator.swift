public import Iterator

extension Infinite.Cycle {

    public struct Iterator: ~Copyable, Iterator::Iterator.`Protocol` {
        @usableFromInline
        let base: Base

        @usableFromInline
        var rest: Base.SubSequence

        @inlinable
        package init(base: Base) {
            self.base = base
            self.rest = base[...]
        }
    }
}

extension Infinite.Cycle.Iterator {

    @inlinable
    public mutating func next() -> Base.Element? {
        let element = rest.popFirst()
        if rest.isEmpty { rest = base[...] }
        return element
    }
}

extension Infinite.Cycle.Iterator: Swift::Sendable where Base: Swift::Sendable, Base.SubSequence: Swift::Sendable {}

extension Infinite.Cycle.Iterator: Swift.Equatable where Base: Swift.Equatable {

    @inlinable
    public static func == (lhs: borrowing Self, rhs: borrowing Self) -> Bool {
        (lhs.base, lhs.rest.startIndex) == (rhs.base, rhs.rest.startIndex)
    }
}
