// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "SwiftUIDevRelKit",
    platforms: [.iOS(.v17), .macOS(.v14)],
    products: [
        .library(name: "SwiftUIDevRelKit", targets: ["SwiftUIDevRelKit"]),
    ],
    targets: [
        .target(name: "SwiftUIDevRelKit"),
    ]
)
