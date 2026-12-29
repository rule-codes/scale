# scale

Use this package when you need per-axis multiplicative factors of a fixed dimension, such as the scale part of a geometric transform, that you combine, invert and store.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/scale", branch: "main")`
- `.product(name: "Scale", package: "scale")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Scale` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Scale

- `Scale` (struct)
- `Scale.FloatLiteralType` (typealias)
- `Scale.IntegerLiteralType` (typealias)
