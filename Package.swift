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
            url: "https://github.com/luciditi-digital-id/age-proof-ios-presence-packages/releases/download/v1.2.1-beta.4849/ageProofPresence.xcframework.zip",
            checksum: "43e5fb3be7d51fa68c3ef47da8ca7a23d9ed0314b6df2d212781af7c19c9c65a"
        )
    ]
)