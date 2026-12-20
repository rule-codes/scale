#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Ordinal
    import Scale
    import Testing

    extension Allocations {
        static let plane = Scale<2, Double>(x: 2, y: 4)

        @Test
        func `Scale equality by hand`() {
            Self.record("Scale.==(_:_:)", expected: 0) {
                Benchmark.consume(Self.plane == Scale<2, Double>(x: 2, y: 3))
            }
        }

        @Test
        func `Scale concatenate by hand`() {
            Self.record("Scale.concatenate(_:with:)", expected: 0) {
                Benchmark.consume(Scale<2, Double>.concatenate(Self.plane, with: Self.plane))
            }
        }

        @Test
        func `Scale concatenating by hand`() {
            Self.record("Scale.concatenating(_:)", expected: 0) {
                Benchmark.consume(Self.plane.concatenating(Self.plane))
            }
        }

        @Test
        func `Scale double by hand`() {
            Self.record("Scale.double", expected: 0) {
                Benchmark.consume(Scale<2, Double>.double)
            }
        }

        @Test
        func `Scale half by hand`() {
            Self.record("Scale.half", expected: 0) {
                Benchmark.consume(Scale<2, Double>.half)
            }
        }

        @Test
        func `Scale hash by hand`() {
            Self.record("Scale.hash(into:)", expected: 0) {
                var hasher = Hasher()
                Self.plane.hash(into: &hasher)
                Benchmark.consume(hasher.finalize())
            }
        }

        @Test
        func `Scale identity by hand`() {
            Self.record("Scale.identity", expected: 0) {
                Benchmark.consume(Scale<2, Double>.identity)
            }
        }

        @Test
        func `Scale init by hand`() {
            Self.record("Scale.init(_: InlineArray<N, Scalar>)", expected: 0) {
                Benchmark.consume(Scale<2, Double>([1.5, 2.5]))
            }
        }

        @Test
        func `Scale scalar init by hand`() {
            Self.record("Scale.init(_: Scalar)", expected: 0) {
                Benchmark.consume(Scale<1, Double>(1.5))
            }
        }

        @Test
        func `Scale inverted by hand`() {
            Self.record("Scale.inverted", expected: 0) {
                Benchmark.consume(Self.plane.inverted)
            }
        }

        @Test
        func `Scale static inverted by hand`() {
            Self.record("Scale.inverted(_:)", expected: 0) {
                Benchmark.consume(Scale<2, Double>.inverted(Self.plane))
            }
        }

        @Test
        func `Scale negation by hand`() {
            Self.record("Scale.prefix -(_:)", expected: 0) {
                Benchmark.consume(-Self.plane)
            }
        }

        @Test
        func `Scale subscript by hand`() {
            Self.record("Scale.subscript(_:)", expected: 0) {
                var scale = Self.plane
                scale[1 as Ordinal] = 5
                Benchmark.consume(scale[0 as Ordinal])
            }
        }

        @Test
        func `Scale uniform by hand`() {
            Self.record("Scale.uniform(_:)", expected: 0) {
                Benchmark.consume(Scale<2, Double>.uniform(Scale(3)))
            }
        }

        @Test
        func `Scale float literal by hand`() {
            Self.record("Scale.init(floatLiteral:)", expected: 0) {
                Benchmark.consume(Scale<1, Double>(floatLiteral: 1.5))
            }
        }

        @Test
        func `Scale integer literal by hand`() {
            Self.record("Scale.init(integerLiteral:)", expected: 0) {
                Benchmark.consume(Scale<1, Double>(integerLiteral: 2))
            }
        }
    }
#endif
