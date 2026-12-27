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
        var iter = makeIterator()
        var result: [Element] = []
        guard let length = Int(exactly: maxLength) else {
            while let element = iter.next() { result.append(element) }
            return result
        }
        result.reserveCapacity(length)
        for _ in 0..<length {
            guard let element = iter.next() else { break }
            result.append(element)
        }
        return result
    }
}
