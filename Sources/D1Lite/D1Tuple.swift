public protocol D1Tuple: Sendable, Hashable, Codable {
  static func from(d1 pairs: [String: D1Value]) throws -> Self
}

extension [String: D1Value]: D1Tuple {
  public static func from(d1 pairs: [String: D1Value]) throws -> [String: D1Value] { pairs }
}
