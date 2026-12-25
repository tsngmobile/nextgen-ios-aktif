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
            url: "https://build.tradesoft.com.tr/repository/Nextgen-Aktif/nextgen/sdk/iOS/0.1.1/AktifSDK.xcframework.zip",
            checksum: "78059e4f7955ae717ff3edb3d152f67df3ef847b53aded80c1560d9f99c3aca3"
        ),
    ]
)
