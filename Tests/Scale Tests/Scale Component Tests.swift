import Scale
import Testing

enum `Scale Component Tests` {}

extension `Scale Component Tests` {
    @Suite struct `Writing a component` {

        @Test
        func `the value of a one dimensional scale is its only factor`() {
            var scale = Scale<1, Double>(2)
            scale.value = 5
            #expect(scale.factors[0] == 5)
        }

        @Test
        func `x and y write their own factors in two dimensions`() {
            var scale = Scale<2, Double>(x: 1, y: 1)
            scale.x = 2
            scale.y = 3
            #expect(scale.factors[0] == 2)
            #expect(scale.factors[1] == 3)
        }

        @Test
        func `x, y and z write their own factors in three dimensions`() {
            var scale = Scale<3, Double>(x: 1, y: 1, z: 1)
            scale.x = 2
            scale.y = 3
            scale.z = 4
            #expect(scale.factors[0] == 2)
            #expect(scale.factors[1] == 3)
            #expect(scale.factors[2] == 4)
        }
    }
}
