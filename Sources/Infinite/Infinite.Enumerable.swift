public import Cardinal
public import Iterator

extension Infinite {

    public protocol Enumerable {
        associatedtype Element
        associatedtype Iterator: ~Copyable, Iterator::Iterator.`Protocol`
        where Iterator.Element == Element, Iterator.Failure == Never
        func makeIterator() -> Iterator
    }
}

extension Infinite.Enumerable where Element: Copyable {

    @inlinable
    public func prefix(_ maxLength: Cardinal) -> [Element] {
        guard let length = Int(exactly: maxLength) else {
            preconditionFailure("Length is not representable as Int")
        }
        var iter = makeIterator()
        var result: [Element] = []
        result.reserveCapacity(length)
        for _ in 0..<length {
            guard let element = iter.next() else { break }
            result.append(element)
        }
        return result
    }

    @available(*, deprecated, message: "rewrite: prefix(Cardinal(UInt($0)))")
    @_disfavoredOverload
    @inlinable
    public func prefix(_ maxLength: Int) -> [Element] {
        prefix(Cardinal(UInt(maxLength)))
    }
}
