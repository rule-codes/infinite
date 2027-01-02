public import Infinite

extension Infinite {
    public enum Laws {}
}

extension Infinite.Laws {
    public static func endlessness<Source: Infinite.Enumerable>(_ source: Source, through count: Cardinal) -> Bool
    where Source.Element: Swift::Equatable {
        let first = source.prefix(count)
        return Cardinal(UInt(first.count)) == count && source.prefix(count) == first
    }

    public static func unfolding<Source: Infinite.Observable>(_ source: Source, through count: Cardinal) -> Bool
    where Source.Element: Swift::Equatable {
        let whole = source.prefix(count)
        guard let head = whole.first else { return true }
        return head == source.head && source.tail.prefix(count).dropLast().elementsEqual(whole.dropFirst())
    }
}
