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
            url: "https://github.com/luciditi-digital-id/age-proof-ios-presence-packages/releases/download/v1.2.1-beta.4827/ageProofPresence.xcframework.zip",
            checksum: "9d98a442fe932d7f01fc1bf5898949cd3cf439aed5da05c666828fe1cb7fc3bb"
        )
    ]
)