#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Infinite
    import Testing

    extension Allocations {
        static let repeated = Infinite.Repeat(7)

        static let cycle = Infinite.Cycle([1, 2, 3])!

        static let mapped = Infinite.Map(Infinite.Repeat(7)) { $0 + 1 }

        static let scanned = Infinite.Scan(initial: 0, source: Infinite.Repeat(1)) { $0 + $1 }

        static let zipped = Infinite.Zip(Infinite.Repeat(1), Infinite.Repeat(2))

        @Test
        func `Observable makeIterator`() {
            let repeated = Self.repeated
            Self.record("Infinite.Observable.makeIterator()", expected: 0) {
                var iterator = repeated.makeIterator()
                Benchmark.consume(iterator.next())
            }
        }

        @Test
        func `Observable iterator next`() {
            var iterator = Self.repeated.makeIterator()
            Self.record("__InfiniteObservableIterator.next()", expected: 0) { Benchmark.consume(iterator.next()) }
        }

        @Test
        func `Enumerable prefix`() {
            let repeated = Self.repeated
            Self.record("Infinite.Enumerable.prefix(_:)", expected: 1) { Benchmark.consume(repeated.prefix(4)) }
        }

        @Test
        func `Cycle equality and hash`() {
            let cycle = Self.cycle
            Self.record("Infinite.Cycle.==(_:_:)", expected: 0) { Benchmark.consume(cycle == cycle) }
            Self.record("Infinite.Cycle.hash(into:)", expected: 0) {
                var hasher = Hasher()
                cycle.hash(into: &hasher)
                Benchmark.consume(hasher.finalize())
            }
        }

        @Test
        func `Cycle head and tail`() {
            let cycle = Self.cycle
            Self.record("Infinite.Cycle.head", expected: 0) { Benchmark.consume(cycle.head) }
            Self.record("Infinite.Cycle.tail", expected: 0) { Benchmark.consume(cycle.tail.head) }
        }

        @Test
        func `Cycle makeIterator`() {
            let cycle = Self.cycle
            Self.record("Infinite.Cycle.makeIterator()", expected: 0) {
                var iterator = cycle.makeIterator()
                Benchmark.consume(iterator.next())
            }
        }

        @Test
        func `Cycle iterator next`() {
            var iterator = Self.cycle.makeIterator()
            Self.record("Infinite.Cycle.Iterator.next()", expected: 0) { Benchmark.consume(iterator.next()) }
            let first = Self.cycle.makeIterator()
            let second = Self.cycle.makeIterator()
            Self.record("Infinite.Cycle.Iterator.==(_:_:)", expected: 0) { Benchmark.consume(first == second) }
        }

        @Test
        func `Map head`() {
            let mapped = Self.mapped
            Self.record("Infinite.Map.head", expected: 0) { Benchmark.consume(mapped.head) }
        }

        @Test
        func `Map tail`() {
            let mapped = Self.mapped
            Self.record("Infinite.Map.tail", expected: 0) { Benchmark.consume(mapped.tail.head) }
        }

        @Test
        func `Map makeIterator`() {
            let mapped = Self.mapped
            Self.record("Infinite.Map.makeIterator()", expected: 0) {
                var iterator = mapped.makeIterator()
                Benchmark.consume(iterator.next())
            }
        }

        @Test
        func `Map iterator next`() {
            var iterator = Self.mapped.makeIterator()
            Self.record("Infinite.Map.Iterator.next()", expected: 0) { Benchmark.consume(iterator.next()) }
        }

        @Test
        func `Scan makeIterator`() {
            let scanned = Self.scanned
            Self.record("Infinite.Scan.makeIterator()", expected: 0) {
                var iterator = scanned.makeIterator()
                Benchmark.consume(iterator.next())
            }
        }

        @Test
        func `Scan iterator next`() {
            var iterator = Self.scanned.makeIterator()
            Self.record("Infinite.Scan.Iterator.next()", expected: 0) { Benchmark.consume(iterator.next()) }
        }

        @Test
        func `Zip head`() {
            let zipped = Self.zipped
            Self.record("Infinite.Zip.head", expected: 0) { Benchmark.consume(zipped.head) }
        }

        @Test
        func `Zip tail`() {
            let zipped = Self.zipped
            Self.record("Infinite.Zip.tail", expected: 0) { Benchmark.consume(zipped.tail.head) }
        }

        @Test
        func `Zip makeIterator`() {
            let zipped = Self.zipped
            Self.record("Infinite.Zip.makeIterator()", expected: 0) {
                var iterator = zipped.makeIterator()
                Benchmark.consume(iterator.next())
            }
        }

        @Test
        func `Zip iterator next`() {
            var iterator = Self.zipped.makeIterator()
            Self.record("Infinite.Zip.Iterator.next()", expected: 0) { Benchmark.consume(iterator.next()) }
        }
    }
#endif
