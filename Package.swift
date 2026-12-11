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
            url: "https://github.com/luciditi-digital-id/age-proof-ios-presence-packages/releases/download/v1.2.1-beta.4845/ageProofPresence.xcframework.zip",
            checksum: "f5956633a6df8eb229bd48dff9ca2fb84d96689f13e102bae5d0d32f0b4f153b"
        )
    ]
)