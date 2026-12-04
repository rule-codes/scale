public struct Scale<let N: Int, Scalar> {

    public var factors: InlineArray<N, Scalar>

    @inlinable
    public init(_ factors: consuming InlineArray<N, Scalar>) {
        self.factors = factors
    }
}

extension Scale: Swift::Sendable where Scalar: Swift::Sendable {}

extension Scale {

    @inlinable
    public subscript<Position: BinaryInteger>(index: Position) -> Scalar {
        get { factors[Int(index)] }
        set { factors[Int(index)] = newValue }
    }
}

extension Scale where Scalar: ExpressibleByIntegerLiteral, Scalar: FloatingPoint {

    @inlinable
    public static var identity: Self {
        Self(InlineArray(repeating: 1))
    }

    @inlinable
    public static func uniform(_ factor: Scale<1, Scalar>) -> Self {
        Self(InlineArray(repeating: factor.value))
    }

    @inlinable
    public static var double: Self {
        Self(InlineArray(repeating: 2))
    }
}

extension Scale where Scalar: BinaryFloatingPoint {

    @inlinable
    public static var half: Self {
        Self(InlineArray(repeating: Scalar(0.5)))
    }
}

extension Scale where N == 1, Scalar: FloatingPoint {

    @inlinable
    public var value: Scalar {
        get { factors[0] }
        set { factors[0] = newValue }
    }

    @inlinable
    public init(_ value: Scalar) {
        self.init([value])
    }

    public static func percent(_ value: Scalar) -> Self { Self(value / 100) }

    public var percent: Scalar { value * 100 }
}

extension Scale where N == 1, Scalar: BinaryFloatingPoint {

    @inlinable
    @_disfavoredOverload
    public static var pi: Self { Self(Scalar.pi) }
}

extension Scale where N == 2 {

    @inlinable
    public var x: Scalar {
        get { factors[0] }
        set { factors[0] = newValue }
    }

    @inlinable
    public var y: Scalar {
        get { factors[1] }
        set { factors[1] = newValue }
    }

    @inlinable
    public init(x: Scalar, y: Scalar) {
        self.init([x, y])
    }
}

extension Scale where N == 3 {

    @inlinable
    public var x: Scalar {
        get { factors[0] }
        set { factors[0] = newValue }
    }

    @inlinable
    public var y: Scalar {
        get { factors[1] }
        set { factors[1] = newValue }
    }

    @inlinable
    public var z: Scalar {
        get { factors[2] }
        set { factors[2] = newValue }
    }

    @inlinable
    public init(x: Scalar, y: Scalar, z: Scalar) {
        self.init([x, y, z])
    }
}

extension Scale where Scalar: FloatingPoint {

    @inlinable
    public static func concatenate(
        _ lhs: Self,
        with rhs: Self
    ) -> Self {
        var result = lhs.factors
        (0..<N).forEach { i in
            result[i] = lhs.factors[i] * rhs.factors[i]
        }
        return Self(result)
    }

    @inlinable
    public func concatenating(_ other: Self) -> Self {
        Self.concatenate(self, with: other)
    }

    @inlinable
    public static func inverted(_ scale: Self) -> Self {
        var result = scale.factors
        (0..<N).forEach { i in
            result[i] = 1 / scale.factors[i]
        }
        return Self(result)
    }

    @inlinable
    public var inverted: Self {
        Self.inverted(self)
    }
}

#if !hasFeature(Embedded)
    extension Scale: Encodable where Scalar: Encodable {

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.unkeyedContainer()
            for i in 0..<N {
                try container.encode(factors[i])
            }
        }
    }

    extension Scale: Decodable where Scalar: Decodable {

        public init(from decoder: any Decoder) throws {
            var container = try decoder.unkeyedContainer()
            if let count = container.count, count != N {
                throw DecodingError.dataCorruptedError(
                    in: container,
                    debugDescription: "Expected exactly \(N) scale factors"
                )
            }
            let factors: InlineArray<N, Scalar> = try InlineArray { _ in
                try container.decode(Scalar.self)
            }
            guard container.isAtEnd else {
                throw DecodingError.dataCorruptedError(
                    in: container,
                    debugDescription: "Expected exactly \(N) scale factors"
                )
            }
            self.init(factors)
        }
    }
#endif

extension Scale: Swift::Comparable where N == 1, Scalar: FloatingPoint {

    @inlinable
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.value < rhs.value
    }
}

extension Scale: Swift::Equatable where Scalar: Swift::Equatable {

    @inlinable
    public static func == (lhs: Self, rhs: Self) -> Bool {
        for i in 0..<N {
            if lhs.factors[i] != rhs.factors[i] { return false }
        }
        return true
    }
}

extension Scale: Swift::ExpressibleByFloatLiteral
where N == 1, Scalar: Swift::ExpressibleByFloatLiteral & FloatingPoint {

    public typealias FloatLiteralType = Scalar.FloatLiteralType

    @inlinable
    public init(floatLiteral value: FloatLiteralType) {
        self.init(Scalar(floatLiteral: value))
    }
}

extension Scale: Swift::ExpressibleByIntegerLiteral
where N == 1, Scalar: Swift::ExpressibleByIntegerLiteral & FloatingPoint {

    public typealias IntegerLiteralType = Scalar.IntegerLiteralType

    @inlinable
    public init(integerLiteral value: IntegerLiteralType) {
        self.init(Scalar(integerLiteral: value))
    }
}

extension Scale: Swift::Hashable where Scalar: Swift::Hashable {

    @inlinable
    public func hash(into hasher: inout Hasher) {
        (0..<N).forEach { i in
            hasher.combine(factors[i])
        }
    }
}
