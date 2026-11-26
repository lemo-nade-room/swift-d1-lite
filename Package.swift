// swift-tools-version: 6.2
import PackageDescription

let package = Package(
  name: "swift-d1-lite",
  platforms: [.macOS(.v26)],
  products: [
    .library(name: "D1Lite", targets: ["D1Lite"])
  ],
  targets: [
    .target(name: "D1Lite", swiftSettings: swiftSettings),
    .testTarget(name: "D1LiteTests", dependencies: ["D1Lite"], swiftSettings: swiftSettings),
  ],
  swiftLanguageModes: [.v6],
)

var swiftSettings: [SwiftSetting] {
  [
    .enableUpcomingFeature("ExistentialAny"),
    .enableUpcomingFeature("InternalImportsByDefault"),
    .enableUpcomingFeature("MemberImportVisibility"),
    .enableUpcomingFeature("InferIsolatedConformances"),
    .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
    .enableUpcomingFeature("ImmutableWeakCaptures"),
  ]
}
