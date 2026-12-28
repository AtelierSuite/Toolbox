#if DEBUG && ATELIER_SCREENSHOTS && targetEnvironment(simulator)
import SceneKit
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
        let students = entries.enumerated().map {
            SelectItem(id: "club-\($0.offset)", value: $0.element)
        }
        for key in ["listOrderItems", "groupListItems", "selectItems"] {
            ListStore.save(key: key, items: students)
        }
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

    static func placeDice(in container: SCNNode) -> [Int] {
        let rotations: [SCNVector3] = [
            SCNVector3(0, 0.28, Float.pi / 2),
            SCNVector3(Float.pi / 2, 0.32, 0),
            SCNVector3(0, -0.18, Float.pi)
        ]
        let locations: [SCNVector3] = [
            SCNVector3(-0.95, 0.625, -1.3),
            SCNVector3(0.94, 0.625, -0.36),
            SCNVector3(-0.65, 0.625, 1.04)
        ]
        return zip(rotations, locations).map { rotation, location in
            let die = DiceGeometry.makeDieNode()
            die.physicsBody = nil
            die.position = location
            die.eulerAngles = rotation
            container.addChildNode(die)
            return DiceGeometry.topFaceValue(for: die)
        }
    }
}
#endif
