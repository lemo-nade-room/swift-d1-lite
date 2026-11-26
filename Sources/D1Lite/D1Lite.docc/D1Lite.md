# ``D1Lite``

Cloudflare D1 の値を Swift で表現します。

## 値の表現

``D1Value`` は D1 の数値を `Double`、文字列を `String`、BLOB を `Data`、
NULL を `.null` として扱います。BLOB は JSON では 0 から 255 の整数の配列になります。
