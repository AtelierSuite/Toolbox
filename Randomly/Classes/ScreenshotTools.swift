#if DEBUG && ATELIER_SCREENSHOTS && targetEnvironment(simulator)
import SwiftUI

enum ScreenshotTools {
    private static var japanese: Bool { Locale.preferredLanguages.first?.hasPrefix("ja") == true }

    static func configure() -> [ViewPath] {
        guard Bundle.main.object(forInfoDictionaryKey: "AtelierScreenshotBuild") as? Bool == true,
              let screen = UserDefaults.standard.string(forKey: "ScreenshotScreen") else { return [] }
        let favorites: [ViewPath] = [.rollDice, .chartPie, .shuffleList, .generateColor]
        let recent: [ViewPath] = [.tossCoin, .pickNumber, .chartBar, .groupList]
        UserDefaults.standard.set(favorites.map(\.rawValue), forKey: "Randomly.FavoriteTools")
        UserDefaults.standard.set(recent.map(\.rawValue), forKey: "Randomly.RecentTools")
        let entries = japanese
            ? ["ユウカ", "ノア", "コユキ", "アリス", "モモイ", "ミドリ", "ユズ", "ヒマリ", "チヒロ"]
            : ["Yuuka", "Noa", "Koyuki", "Aris", "Momoi", "Midori", "Yuzu", "Himari", "Chihiro"]
        ListStore.save(key: "listOrderItems", items: entries.enumerated().map {
            SelectItem(id: "club-\($0.offset)", value: $0.element)
        })
        return ViewPath(rawValue: screen).map { [$0] } ?? []
    }

    static func points(count: Int) -> [ChartDataPoint] {
        let labels = japanese
            ? ["図書", "科学", "美術", "放送", "園芸", "料理"] : ["Books", "Tech", "Art", "Radio", "Plants", "Café"]
        let values = [46.0, 82, 32, 64, 53, 91]
        return (0..<count).map { index in
            let sample = index % values.count
            return ChartDataPoint(label: labels[sample], value: values[sample],
                                  color: ChartDataPoint.chartColors[sample])
        }
    }
}
#endif
