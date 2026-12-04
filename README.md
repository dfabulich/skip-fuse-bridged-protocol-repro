# Skip Fuse bridged protocol default implementation repro

A Kotlin class that implements a bridged Swift protocol crashes when it calls a default implementation from the protocol's extension.

- `Sources/GreeterLib` is a native (Skip Fuse) module with `bridging: true`. It declares `public protocol Greeter` with a default `greet(times:)` in an extension.
- `Sources/ReproLib` is a transpiled (Skip Lite) module that depends on `GreeterLib`. It declares two classes that conform to `Greeter`: `OverridingGreeter` implements `greet`, and `InheritingGreeter` doesn't.
- `Sources/ReproApp` is a native app with a button for each.

## Reproduce

Build and launch the app on an Android emulator, for example with `skip app launch --android`.

- Tap "Overriding greet": the app shows "override 2".
- Tap "Inherited greet": the app process terminates.

Expected: "Inherited greet" shows "hi hi ", the result of the default implementation.

Reproduced with Skip 1.9.24 on an Android 14 emulator.
