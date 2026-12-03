// swift-tools-version: 5.7
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "BlueStackAmazonPublisherServicesAdapter",
    platforms: [.iOS(.v15)],
    products: [
        .library(
            name: "BlueStackAmazonPublisherServicesAdapter",
            targets: ["BlueStackAmazonPublisherServicesAdapterTarget"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/azerion/BlueStackSDK.git", .upToNextMinor(from: "6.2.0")),
        .package(url: "https://github.com/amzn/swift-package-manager-amazon-aps", exact: "5.6.6")
    ],
    targets: [
        .target(
            name: "BlueStackAmazonPublisherServicesAdapterTarget",
            dependencies: [
                .product(name: "AmazonPublisherServicesSDK", package: "swift-package-manager-amazon-aps"),
                .target(name: "BlueStackAmazonPublisherServicesAdapter", condition: .when(platforms: [.iOS])),
                .product(name: "BlueStackSDK", package: "BlueStack-Bidding-Adapter", condition: .when(platforms: [.iOS]))
            ],
            path: "BlueStackAmazonPublisherServicesAdapterWrapper"
        ),
        .binaryTarget(
            name: "BlueStackAmazonPublisherServicesAdapter",
            path: "BlueStackAmazonPublisherServicesAdapter.xcframework"
        )
    ]
)
