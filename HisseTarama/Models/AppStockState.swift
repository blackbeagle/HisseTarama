import Foundation

final class AppStockState {

    static let shared = AppStockState()

    private init() {}

    // MARK: - Selected Stock

    private(set) var selectedStock: Stock?

    func selectStock(_ stock: Stock) {
        selectedStock = stock
    }

    func clearSelectedStock() {
        selectedStock = nil
    }

    // MARK: - Watchlists

    private(set) var watchlists: [Watchlist] = [

        Watchlist(
            name: "Takip Listem",
            stocks: [
                Stock(symbol: "SISE", name: "Şişecam"),
                Stock(symbol: "FROTO", name: "Ford Otomotiv"),
                Stock(symbol: "PGSUS", name: "Pegasus"),
                Stock(symbol: "THYAO", name: "Türk Hava Yolları"),
                Stock(symbol: "SAHOL", name: "Sabancı Holding"),
                Stock(symbol: "KCHOL", name: "Koç Holding"),
                Stock(symbol: "TCELL", name: "Turkcell"),
                Stock(symbol: "TTKOM", name: "Türk Telekom"),
                Stock(symbol: "ISCTR", name: "İş Bankası C"),
                Stock(symbol: "AKBNK", name: "Akbank"),
                Stock(symbol: "YKBNK", name: "Yapı Kredi"),
                Stock(symbol: "GARAN", name: "Garanti BBVA"),
                Stock(symbol: "ASELS", name: "ASELS"),
                Stock(symbol: "TUPRAS", name: "TUPRAS"),
                Stock(symbol: "BIMAS", name: "BIMAS"),
                Stock(symbol: "EREGL", name: "EREGL"),
                Stock(symbol: "AEFES", name: "AEFES"),
                Stock(symbol: "BIMAS", name: "BIMAS"),
                Stock(symbol: "EKGYO", name: "EKGYO"),
                Stock(symbol: "GUBRF", name: "GUBRF"),
                Stock(symbol: "KRDMD", name: "KRDMD"),
                Stock(symbol: "MGROS", name: "MGROS"),
                Stock(symbol: "PETKM", name: "PETKM"),
                Stock(symbol: "SASA", name: "SASA"),
                Stock(symbol: "ASTOR", name: "ASTOR"),
                Stock(symbol: "TAVHL", name: "TAVHL"),
                Stock(symbol: "TRMET", name: "TRMET"),
                Stock(symbol: "TRALT", name: "TRALT"),
                Stock(symbol: "ENKAI", name: "ENKAI"),
                Stock(symbol: "TOASO", name: "TOASO"),
                
                Stock(symbol: "YATAS", name: "YATAS"),
                Stock(symbol: "CCOLA", name: "CCOLA")
            ]
        )
    ]

    // MARK: - Scans

    private(set) var scans: [Scan] = []

    // MARK: - Scan Results

    private(set) var scanResults: [ScanResult] = []

    // MARK: - Watchlist

    func addWatchlist(_ watchlist: Watchlist) {
        watchlists.append(watchlist)
    }

    // MARK: - Scan

    func addScan(_ scan: Scan) {
        scans.append(scan)
    }

    // MARK: - Scan Result

    func setScanResults(_ results: [ScanResult]) {

        let scanIDs = Set(
            results.map { $0.scanID }
        )

        scanResults.removeAll {
            scanIDs.contains($0.scanID)
        }

        scanResults.append(contentsOf: results)
    }
}
