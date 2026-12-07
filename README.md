# swift-emas-push-kit

阿里云 EMAS 移动推送 iOS 原生依赖的 Swift Package Manager 分发包。

本仓库只包含 `Package.swift` 与说明文档，二进制产物托管在阿里云 OSS，通过版本 tag 对外分发。

## 产品

| 产品 | 包含的二进制 |
|---|---|
| `EmasPushKit` | `CloudPushSDK`、`AlicloudELS`、`UTDID` |

只暴露聚合产品 `EmasPushKit`：`CloudPushSDK` 依赖另外两个模块，单独引入会导致符号缺失，三者版本也需保持一致。

## 版本

本包以 git tag 发版，建议使用 `from:` 或 `exact:` 约束。各二进制的版本与 checksum 见 `Package.swift`，每次发布对应一个新 tag。

已接入的工程升级时需重新解析依赖：删除 `Package.resolved` 或执行 `swift package update`（Xcode 中为 Update to Latest Package Versions）。仅修改版本约束不会自动升级。

## 接入

要求 iOS 12 及以上。

Swift Package Manager：

1. Xcode → File → Add Package Dependencies
2. 输入仓库地址 `https://github.com/aliyun/swift-emas-push-kit`
3. 选择版本 tag，链接产品 `EmasPushKit`

CocoaPods 仍可使用 `AlicloudPush` pod（`source 'https://github.com/aliyun/aliyun-specs.git'`），与 SPM 通道同源同版本。

Flutter 插件 `aliyun_push` 已通过自身 `Package.swift` 引用本包，接入方无需额外配置。

`EmasPushKit` 为静态二进制，接入 target 需添加 `OTHER_LDFLAGS = -ObjC`，否则二进制内的 Objective-C Category 会被链接器丢弃（无编译报错，运行期才暴露）。

## License

[MIT](LICENSE)
