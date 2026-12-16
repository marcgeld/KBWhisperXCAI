// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "KBWhisperXCAI",
    platforms: [
        .iOS("27.0"),
        .macOS("27.0")
    ],
    products: [
        .library(
            name: "KBWhisperXCAI",
            targets: ["KBWhisperXCAI"]
        )
    ],
    targets: [
        .target(
            name: "CKBWhisperXCAI",
            publicHeadersPath: "include"
        ),
        .target(
            name: "KBWhisperXCAI",
            dependencies: ["CKBWhisperXCAI"],
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency")
            ]
        ),
        .testTarget(
            name: "KBWhisperXCAITests",
            dependencies: ["KBWhisperXCAI"],
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency")
            ]
        )
    ],
    cLanguageStandard: .c17,
    cxxLanguageStandard: .cxx20
)
