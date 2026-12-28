// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "AktifSDK",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "AktifSDK", targets: ["AktifSDK"]),
    ],
    targets: [
        // url ve checksum her yayında otomatik güncellenir; elle değiştirmeyin.
        .binaryTarget(
            name: "AktifSDK",
            url: "https://build.tradesoft.com.tr/repository/Nextgen-Aktif/nextgen/sdk/iOS/0.1.2/AktifSDK.xcframework.zip",
            checksum: "91ce9db4ec0b1d7b745da9a7caba5a9957f5cf5803f08da7fcbd745e7cf354c5"
        ),
    ]
)
