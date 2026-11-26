# swift-d1-lite

Swift パッケージ `D1Lite` は、Cloudflare D1 の数値、文字列、BLOB、NULL を
列挙型 `D1Value` で表します。

## 使い方

Swift Package Manager で利用するプロダクトは `D1Lite` です。
`D1Value` は `Codable` に準拠し、BLOB を JSON のバイト配列として読み書きします。

```swift
import D1Lite
import Foundation

let value = D1Value.data(Data([0, 128, 255]))
let json = try JSONEncoder().encode(value)  // [0,128,255]
let decoded = try JSONDecoder().decode(D1Value.self, from: json)
```

ローカルで Worker と D1 を起動する手順は [Worker の README](Worker/README.md) にあります。

## ライセンス

MIT License
