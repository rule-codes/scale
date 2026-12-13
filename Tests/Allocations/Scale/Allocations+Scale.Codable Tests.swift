#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Foundation
    import Scale
    import Testing

    extension Allocations {
        static let encoded = Data("[2,4]".utf8)

        @Test
        func `Scale encode by hand`() {
            let encoder = JSONEncoder()
            Self.record("Scale.encode(to:)", expected: 10) {
                do { Benchmark.consume(try encoder.encode(Scale<2, Double>(x: 2, y: 4))) } catch {}
            }
        }

        @Test
        func `Scale decode by hand`() {
            let decoder = JSONDecoder()
            Self.record("Scale.init(from:)", expected: 14) {
                do { Benchmark.consume(try decoder.decode(Scale<2, Double>.self, from: Self.encoded)) } catch {}
            }
        }
    }
#endif
