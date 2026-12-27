// swift-tools-version:5.9
// Swift Package for the HiTechCloud Pay Connect SDK. The sources live in swift/; this manifest sits at the
// repository root because SwiftPM resolves packages by git tag from the root.
import PackageDescription

let package = Package(
    name: "HiTechCloudPayconnect",
    platforms: [.iOS(.v15), .macOS(.v12), .tvOS(.v15), .watchOS(.v8)],
    products: [
        .library(name: "HiTechCloudPayconnect", targets: ["HiTechCloudPayconnect"]),
    ],
    dependencies: [
        // CryptoKit on Apple platforms, swift-crypto (same API) on Linux
        .package(url: "https://github.com/apple/swift-crypto.git", "3.0.0"..<"5.0.0"),
    ],
    targets: [
        .target(
            name: "HiTechCloudPayconnect",
            dependencies: [.product(name: "Crypto", package: "swift-crypto", condition: .when(platforms: [.linux]))],
            path: "swift/Sources/HiTechCloudPayconnect"
        ),
        .testTarget(
            name: "HiTechCloudPayconnectTests",
            dependencies: ["HiTechCloudPayconnect"],
            path: "swift/Tests/HiTechCloudPayconnectTests"
        ),
        .executableTarget(
            name: "HiTechCloudPayconnectExample",
            dependencies: ["HiTechCloudPayconnect"],
            path: "swift/Examples/Basic"
        ),
    ]
)
