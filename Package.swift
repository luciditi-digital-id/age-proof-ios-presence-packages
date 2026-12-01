// swift-tools-version:5.7
import PackageDescription

let package = Package(
    name: "AgeProofPresence",
    platforms: [.iOS(.v16)],
    products: [
        .library(name: "AgeProofPresence", targets: ["AgeProofPresence"])
    ],
    targets: [
        .binaryTarget(
            name: "AgeProofPresence",
            url: "https://github.com/luciditi-digital-id/age-proof-ios-presence-packages/releases/download/v1.2.1-beta.4815/ageProofPresence.xcframework.zip",
            checksum: "7bf3425d2780b1f46d61638c75a3f4478386d6eaee32f2dd3bd7fecd117eda74"
        )
    ]
)