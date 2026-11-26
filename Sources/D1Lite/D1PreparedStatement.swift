public struct D1PreparedStatement: Sendable, Hashable, Codable {
  public var query: String
  public var params: [D1Value]

  public init(query: String, params: [D1Value]) {
    self.query = query
    self.params = params
  }
}
