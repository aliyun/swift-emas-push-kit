// swift-tools-version: 5.9
import PackageDescription

let baseURL = "https://ios-repo.oss-cn-shanghai.aliyuncs.com/.spmrepo"

// 每个二进制独立版本，地址为 <baseURL>/<name>/<version>/<name>.zip。
struct Binary {
    let name: String
    let version: String
    let checksum: String
    var url: String { "\(baseURL)/\(name)/\(version)/\(name).zip" }
}

let utdid = Binary(
    name: "UTDID",
    version: "1.6.1.1",
    checksum: "2d32e1787686112997917cdf4e3d64524efd7328e53d0b01387430e443b17baa"
)

let els = Binary(
    name: "AlicloudELS",
    version: "1.0.4",
    checksum: "6a0f9b5b240ae3a992d7a74c24b8db5a77c071250ccafd30f733e8b8cbc5c7d4"
)

let push = Binary(
    name: "CloudPushSDK",
    version: "3.2.4",
    checksum: "bd6be5754e69abf4ad96afa5f09819ce9bdbd53a73a9811bde4a976b534f1159"
)

let package = Package(
    name: "EmasPushBinaries",
    platforms: [.iOS(.v12)],
    products: [
        // 只暴露聚合 product：CloudPushSDK 强依赖 ELS 与 UTDID，单独取用会缺符号。
        .library(name: "EmasPushKit", targets: ["CloudPushSDK", "AlicloudELS", "UTDID"])
    ],
    targets: [
        .binaryTarget(name: "UTDID", url: utdid.url, checksum: utdid.checksum),
        .binaryTarget(name: "AlicloudELS", url: els.url, checksum: els.checksum),
        .binaryTarget(name: "CloudPushSDK", url: push.url, checksum: push.checksum)
    ]
)
