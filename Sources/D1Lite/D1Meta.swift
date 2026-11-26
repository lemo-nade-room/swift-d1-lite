/// D1 が SQL 文ごとに返す実行メタデータ.
public struct D1Meta: Sendable, Hashable, Codable {
  /// ミリ秒単位のクエリ実行時間.
  public var duration: Double
  /// クエリ実行後のデータベースのバイト数.
  public var sizeAfter: Int
  /// 読み取った行数.
  public var rowsRead: Int
  /// 書き込んだ行数.
  public var rowsWritten: Int
  /// 最後に挿入された行の ID.
  public var lastRowID: Int
  /// この SQL 文がデータベースを変更したかどうか.
  public var changedDB: Bool
  /// この SQL 文が変更した行数.
  public var changes: Int
  /// クエリを実行したリージョン.
  public var servedByRegion: String?
  /// クエリを実行したデータセンターの空港コード.
  public var servedByColo: String?
  /// プライマリでクエリを実行したかどうか.
  public var servedByPrimary: Bool?
  /// データベースで計測した実行時間の内訳.
  public var timings: Timings?
  /// 初回と自動リトライを合わせた試行回数.
  public var totalAttempts: Int?

  /// SQL 文の実行メタデータを作成します.
  public init(
    duration: Double,
    sizeAfter: Int,
    rowsRead: Int,
    rowsWritten: Int,
    lastRowID: Int,
    changedDB: Bool,
    changes: Int,
    servedByRegion: String? = nil,
    servedByColo: String? = nil,
    servedByPrimary: Bool? = nil,
    timings: Timings? = nil,
    totalAttempts: Int? = nil,
  ) {
    self.duration = duration
    self.sizeAfter = sizeAfter
    self.rowsRead = rowsRead
    self.rowsWritten = rowsWritten
    self.lastRowID = lastRowID
    self.changedDB = changedDB
    self.changes = changes
    self.servedByRegion = servedByRegion
    self.servedByColo = servedByColo
    self.servedByPrimary = servedByPrimary
    self.timings = timings
    self.totalAttempts = totalAttempts
  }

  private enum CodingKeys: String, CodingKey {
    case duration
    case sizeAfter = "size_after"
    case rowsRead = "rows_read"
    case rowsWritten = "rows_written"
    case lastRowID = "last_row_id"
    case changedDB = "changed_db"
    case changes
    case servedByRegion = "served_by_region"
    case servedByColo = "served_by_colo"
    case servedByPrimary = "served_by_primary"
    case timings
    case totalAttempts = "total_attempts"
  }

  /// データベースで計測した実行時間の内訳.
  public struct Timings: Sendable, Hashable, Codable {
    /// SQL の実行にかかったミリ秒数.
    public var sqlDurationMs: Double

    /// SQL の実行時間を指定して作成します.
    public init(sqlDurationMs: Double) {
      self.sqlDurationMs = sqlDurationMs
    }

    private enum CodingKeys: String, CodingKey {
      case sqlDurationMs = "sql_duration_ms"
    }
  }
}
