public struct D1Result<T: Sendable & Hashable & Codable>: Sendable, Hashable, Codable {
  public var results: T
  public var meta: D1Meta

  public init(results: T, meta: D1Meta) {
    self.results = results
    self.meta = meta
  }
}
