// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "TATAMI",
    defaultLocalization: "fr",
    platforms: [
        .iOS(.v17),
        .macOS(.v14)
    ],
    products: [
        .library(
            name: "TATAMICore",
            targets: ["TATAMICore"]
        )
    ],
    targets: [
        .target(
            name: "TATAMICore",
            path: "TATAMI/Models"
        ),
        .testTarget(
            name: "TATAMITests",
            dependencies: ["TATAMICore"],
            path: "Tests/TATAMITests"
        )
    ]
)
