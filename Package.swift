// swift-tools-version:6.0
import Foundation
import PackageDescription

// SDK version the demo claims to link against; AppKit picks its compatibility behavior from it.
let demoSDK = ProcessInfo.processInfo.environment["BETTER_SETTINGS_DEMO_SDK"] ?? "27.0"

let package = Package(
    name: "BetterSettings",
    defaultLocalization: "en",
    platforms: [
        .macOS(.v13)
    ],
    products: [
        .library(
            name: "BetterSettings",
            targets: ["BetterSettings"]
        ),
        .executable(
            name: "better-settings-demo",
            targets: ["better-settings-demo"]
        )
    ],
    targets: [
        // macOS-native, dependency-free settings window framework.
        // macOS-style sidebar with section search + scroll-to-section navigation,
        // modeled on the BetterAudio preferences window.
        .target(
            name: "BetterSettings",
            swiftSettings: [
                .swiftLanguageMode(.v6)
            ]
        ),
        // Minimal runnable wiring example. Doubles as a compile-time API contract.
        .executableTarget(
            name: "better-settings-demo",
            dependencies: ["BetterSettings"],
            swiftSettings: [
                .swiftLanguageMode(.v6)
            ],
            // SwiftPM stamps sdk = minos (13.0); AppKit then runs the demo in old-SDK
            // compatibility mode, which draws bands around the sidebar accessories on macOS 26+.
            linkerSettings: [
                .unsafeFlags(["-Xlinker", "-platform_version", "-Xlinker", "macos", "-Xlinker", "13.0", "-Xlinker", demoSDK])
            ]
        ),
        .testTarget(
            name: "BetterSettingsTests",
            dependencies: ["BetterSettings"],
            swiftSettings: [
                .swiftLanguageMode(.v6)
            ]
        )
    ]
)
