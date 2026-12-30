public import Iterator

extension Infinite.Cycle {

    public struct Iterator: ~Copyable, Iterator::Iterator.`Protocol` {
        @usableFromInline
        let base: Base

        @usableFromInline
        var index: Base.Index

        @inlinable
        package init(base: Base) {
            self.base = base
            self.index = base.startIndex
        }
    }
}

extension Infinite.Cycle.Iterator {

    @inlinable
    public mutating func next() -> Base.Element? {
        let element = base[index]
        base.formIndex(after: &index)
        if index == base.endIndex {
            index = base.startIndex
        }
        return element
    }
}

extension Infinite.Cycle.Iterator: Swift::Sendable where Base: Swift::Sendable, Base.Index: Swift::Sendable {}

extension Infinite.Cycle.Iterator: Swift.Equatable where Base: Swift.Equatable {}
