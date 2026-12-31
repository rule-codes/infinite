# infinite

Use this package when you need a sequence that never ends: a constant (Infinite.Repeat), a nonempty collection repeated forever (Infinite.Cycle), a value under repeated transformation (Infinite.Iterate), elements produced from evolving state (Infinite.Unfold), or a mapping, positional pairing or running accumulation of such a sequence...

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/infinite", branch: "main")`
- `.product(name: "Infinite", package: "infinite")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Infinite` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Infinite

- `Infinite` (enum)
- `Infinite.Cycle` (struct)
- `Infinite.Cycle.Iterator` (struct)
- `Infinite.Enumerable` (protocol)
- `Infinite.Iterate` (struct)
- `Infinite.Map` (struct)
- `Infinite.Map.Iterator` (struct)
- `Infinite.Observable` (protocol)
- `Infinite.Repeat` (struct)
- `Infinite.Scan` (struct)
- `Infinite.Scan.Iterator` (struct)
- `Infinite.Scan.Iterator.Element` (typealias)
- `Infinite.Unfold` (struct)
- `Infinite.Zip` (struct)
- `Infinite.Zip.Iterator` (struct)
- `Infinite.Zip.Iterator.Element` (typealias)
