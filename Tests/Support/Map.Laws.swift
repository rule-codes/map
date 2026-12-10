public import Map

extension Map where Source: ~Copyable & ~Escapable, Target: ~Copyable & ~Escapable {

    @frozen
    public enum Laws {}
}

extension Map.Laws where Target: Equatable, Failure: Equatable {

    @inlinable
    public static func forwarding(
        _ transform: @escaping (_ source: Source) throws(Failure) -> Target,
        _ source: Source
    ) -> Bool {
        let witness = Map(transform)
        let expected = Result { () throws(Failure) in try transform(source) }
        let actual = Result { () throws(Failure) in try witness(source) }
        return actual == expected
    }

    @inlinable
    public static func composition<Middle>(
        _ first: @escaping (_ source: Source) throws(Failure) -> Middle,
        then second: @escaping (_ middle: Middle) throws(Failure) -> Target,
        _ source: Source
    ) -> Bool {
        let inner = Map<Source, Middle, Failure>(first)
        let outer = Map<Middle, Target, Failure>(second)
        let composed = Map { (source: Source) throws(Failure) -> Target in try second(first(source)) }
        let expected = Result { () throws(Failure) in try outer(inner(source)) }
        let actual = Result { () throws(Failure) in try composed(source) }
        return actual == expected
    }
}

extension Map.Laws where Source == Target, Target: Equatable, Failure == Never {

    @inlinable
    public static func identity(_ source: Source) -> Bool {
        Map { (source: Source) in source }(source) == source
    }
}
