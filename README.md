# map

Use this package when you need a transformation from one value to another as a value you can store and pass around: it consumes its source, may fail with one typed error, and works for noncopyable and nonescapable sources and targets, including a target whose lifetime is scoped to the source (a Span in, a Span out).

Class: atom.

## Products

- `Map` (library)
- `Map Test Support` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Map

- `Map` (struct)
- `Map.Error` (enum)

## Laws

- `Map.Laws.composition(_:then:_:)`
- `Map.Laws.forwarding(_:_:)`
- `Map.Laws.identity(_:)`
