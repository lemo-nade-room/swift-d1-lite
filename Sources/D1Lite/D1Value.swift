public import Foundation

/// Cloudflare D1 の値型.
public enum D1Value: Sendable, Hashable, Codable {
  /// INTEGER or REAL
  case number(Double)
  /// TEXT
  case string(String)
  /// BLOB
  case data(Data)
  /// NULL
  case null

  /// デコーダーから値を復元します.
  public init(from decoder: any Decoder) throws {
    let container = try decoder.singleValueContainer()
    self =
      if container.decodeNil() {
        .null
      } else if let number = try? container.decode(Double.self) {
        .number(number)
      } else if let string = try? container.decode(String.self) {
        .string(string)
      } else {
        .data(Data(try container.decode([UInt8].self)))
      }
  }

  /// エンコーダーに値を出力します.
  public func encode(to encoder: any Encoder) throws {
    var container = encoder.singleValueContainer()
    switch self {
    case .null: try container.encodeNil()
    case .number(let number): try container.encode(number)
    case .string(let string): try container.encode(string)
    case .data(let data): try container.encode(Array(data))
    }
  }
}
