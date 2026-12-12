#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Bessel
    import Numeric
    import Testing

    extension Allocations {
        @Test
        func `Bessel.First.init(order:)`() {
            Self.record("Bessel.First.init(order:)", expected: 0) { Benchmark.consume(Bessel.First<Double>(order: 2)) }
        }

        @Test
        func `Bessel.First.value(at:)`() {
            Self.record("Bessel.First.value(at:)", expected: 0) {
                Benchmark.consume(Bessel.First<Double>(order: 2).value(at: 5))
            }
        }

        @Test
        func `Bessel.First.slope(at:)`() {
            Self.record("Bessel.First.slope(at:)", expected: 0) {
                Benchmark.consume(Bessel.First<Double>(order: 2).slope(at: 5))
            }
        }

        @Test
        func `Bessel.First.zeros(_:)`() {
            Self.record("Bessel.First.zeros(_:)", expected: 1) {
                Benchmark.consume(Bessel.First<Double>(order: 2).zeros(3))
            }
        }
    }
#endif
