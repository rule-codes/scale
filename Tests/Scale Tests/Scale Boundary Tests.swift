import Scale
import Testing

enum `Scale Boundary Tests` {}

extension `Scale Boundary Tests` {
    @Suite
    struct `Scale boundaries` {
        @Test
        func `the presets fill every factor`() {
            #expect(Scale<3, Double>.identity == Scale(x: 1, y: 1, z: 1))
            #expect(Scale<2, Double>.double == Scale(x: 2, y: 2))
            #expect(Scale<2, Double>.half == Scale(x: 0.5, y: 0.5))
            #expect(Scale<3, Double>.uniform(Scale(4)) == Scale(x: 4, y: 4, z: 4))
        }

        @Test
        func `concatenation multiplies factor by factor`() {
            let scale = Scale<2, Double>(x: 2, y: 3)
            #expect(scale.concatenating(Scale(x: 5, y: 7)) == Scale(x: 10, y: 21))
            #expect(scale.concatenating(.identity) == scale)
        }

        @Test
        func `a scale concatenated with its inverse is the identity`() {
            let scale = Scale<3, Double>(x: 2, y: 0.25, z: -4)
            #expect(scale.concatenating(scale.inverted) == .identity)
            #expect(scale.inverted.inverted == scale)
        }

        @Test
        func `inverting a zero factor gives infinity with the sign of the zero`() {
            let inverted = Scale<2, Double>(x: 0, y: -0.0).inverted
            #expect(inverted.x == .infinity)
            #expect(inverted.y == -.infinity)
        }

        @Test
        func `a zero factor concatenated with its inverse gives NaN`() {
            let scale = Scale<2, Double>(x: 0, y: 4)
            let product = scale.concatenating(scale.inverted)
            #expect(product.x.isNaN)
            #expect(product.y == 1)
        }

        @Test
        func `negation flips every factor`() {
            #expect(-Scale<3, Double>(x: 1, y: -2, z: 0) == Scale(x: -1, y: 2, z: 0))
        }

        @Test
        func `percent round trips`() {
            #expect(Scale<1, Double>.percent(50).value == 0.5)
            #expect(Scale<1, Double>(0.25).percent == 25)
            #expect(Scale<1, Double>.percent(0).value == 0)
        }

        @Test
        func `literals and ordering work for one factor`() {
            let two: Scale<1, Double> = 2
            let half: Scale<1, Double> = 0.5
            #expect(half < two)
            #expect(!(two < two))
            #expect(abs(Scale<1, Double>(-0.0)).value == 0)
        }

        @Test
        func `a position selects and sets one factor`() throws {
            var scale = Scale<3, Double>(x: 2, y: 3, z: 5)
            let position = try #require(Finite.Ordinal<3>(1 as Ordinal))
            #expect(scale[.zero] == 2)
            #expect(scale[position] == 3)
            #expect(try scale[#require(Finite.Ordinal<3>.max())] == 5)
            scale[position] = 7
            #expect(scale == Scale(x: 2, y: 7, z: 5))
        }

        @Test
        func `a scale concatenated with its inverse is the identity up to rounding`() {
            let scale = Scale<3, Double>(x: 3, y: 0.1, z: -7)
            let product = scale.concatenating(scale.inverted)
            #expect(abs(product.x - 1) <= 1e-15)
            #expect(abs(product.y - 1) <= 1e-15)
            #expect(abs(product.z - 1) <= 1e-15)
        }

        @Test
        func `no position outside the factors can be made`() {
            #expect(Finite.Ordinal<3>(2 as Ordinal) != nil)
            #expect(Finite.Ordinal<3>(3 as Ordinal) == nil)
        }

        @Test
        func `a NaN factor is not equal to itself`() {
            #expect(Scale<1, Double>(.nan) != Scale<1, Double>(.nan))
        }
    }
}
