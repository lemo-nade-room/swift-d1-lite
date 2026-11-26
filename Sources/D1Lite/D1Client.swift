public protocol D1Client: Sendable {
  func batch(_ statements: [D1PreparedStatement]) async throws -> [D1Result<[String: D1Value]>]
}
