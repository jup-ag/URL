// swift-tools-version: 5.10
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

// Fork of davidsteppenbeck/URL for Jupiter Mobile.
//
// The only change from upstream is that the `URLMacros` macro target is not declared here, and
// with it the swift-syntax dependency, the `URLClient` demo executable and the macro's own test
// target. `Sources/URLMacros` is still present and still the source of truth — it is built by
// Jupiter's `ios/scripts/build-macro.sh` into a universal binary that is checked in under
// `ios/Jupiter/Macros` and supplied to the compiler with `-load-plugin-executable`, the same
// arrangement already used for the ComposableArchitecture, CasePaths and CommonKit plugins.
//
// Why: a `.macro` target drags swift-syntax into the build graph of everything downstream. This
// package was the last one in Jupiter still doing that, and it cost roughly 300 swift-syntax
// source files on every clean build — to expand a macro whose plugin was already prebuilt
// everywhere else. Declaring `apple/swift-syntax` here also collided with the
// `swiftlang/swift-syntax` the point-free packages resolve, since both carry the identity
// `swift-syntax`, which SwiftPM warns will become a hard error.
//
// The `#URL` declaration in Sources/URL/URL.swift is untouched: `#externalMacro(module:
// "URLMacros", …)` names the plugin module, not a target in this package, so the compiler
// resolves it from the loaded plugin executable.
let package = Package(
    name: "URL",
    platforms: [.macOS(.v10_15), .iOS(.v13), .tvOS(.v13), .watchOS(.v6), .macCatalyst(.v13)],
    products: [
        .library(
            name: "URL",
            targets: ["URL"]
        )
    ],
    targets: [
        .target(name: "URL")
    ]
)
