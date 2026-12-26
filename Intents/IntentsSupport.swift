import AppIntents
import Foundation

// MARK: - Select Country

struct SelectCountry: AppIntent {
    static var title: LocalizedStringResource { "Intent.SelectCountry.Title" }
    static var description: IntentDescription { "Intent.SelectCountry.Description" }

    func perform() async throws -> some IntentResult & ReturnsValue<String> {
        guard let isoCode = Country.allCountries.randomElement()?.isoCode else {
            throw IntentError.wordlistUnavailable
        }
        let name = Locale.current.localizedString(forRegionCode: isoCode) ?? isoCode
        return .result(value: "\(name) (\(isoCode))")
    }
}

// MARK: - Shortcuts Provider

struct RandomlyShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        AppShortcut(
            intent: GenerateNumberInRange(),
            phrases: [
                "Generate a random number with \(.applicationName)",
                "Pick a random number with \(.applicationName)"
            ],
            shortTitle: "Intent.Shortcut.GenerateNumber",
            systemImageName: "number"
        )
        AppShortcut(
            intent: GenerateWord(),
            phrases: [
                "Generate a random word with \(.applicationName)"
            ],
            shortTitle: "Intent.Shortcut.GenerateWord",
            systemImageName: "textformat"
        )
        AppShortcut(
            intent: GeneratePassword(),
            phrases: [
                "Generate a random password with \(.applicationName)"
            ],
            shortTitle: "Intent.Shortcut.GeneratePassword",
            systemImageName: "key"
        )
        AppShortcut(
            intent: SelectEmoji(),
            phrases: [
                "Pick a random emoji with \(.applicationName)"
            ],
            shortTitle: "Intent.Shortcut.SelectEmoji",
            systemImageName: "face.smiling"
        )
        AppShortcut(
            intent: SelectCountry(),
            phrases: [
                "Pick a random country with \(.applicationName)"
            ],
            shortTitle: "Intent.Shortcut.SelectCountry",
            systemImageName: "globe"
        )
        AppShortcut(
            intent: FlipCoin(),
            phrases: [
                "Flip a coin with \(.applicationName)",
                "Toss a coin with \(.applicationName)"
            ],
            shortTitle: "Intent.Shortcut.FlipCoin",
            systemImageName: "circle.lefthalf.filled"
        )
        AppShortcut(
            intent: RollDice(),
            phrases: [
                "Roll dice with \(.applicationName)",
                "Roll a die with \(.applicationName)"
            ],
            shortTitle: "Intent.Shortcut.RollDice",
            systemImageName: "dice"
        )
        AppShortcut(
            intent: DrawCard(),
            phrases: [
                "Draw a card with \(.applicationName)",
                "Draw a playing card with \(.applicationName)"
            ],
            shortTitle: "Intent.Shortcut.DrawCard",
            systemImageName: "suit.spade"
        )
        AppShortcut(
            intent: GenerateUUIDv4(),
            phrases: [
                "Generate a UUID with \(.applicationName)"
            ],
            shortTitle: "Intent.Shortcut.GenerateUUID",
            systemImageName: "number.square"
        )
        AppShortcut(
            intent: GeneratePassphrase(),
            phrases: [
                "Generate a passphrase with \(.applicationName)"
            ],
            shortTitle: "Intent.Shortcut.GeneratePassphrase",
            systemImageName: "key.horizontal"
        )
    }
}

// MARK: - Errors

enum IntentError: Error, CustomLocalizedStringResourceConvertible {
    case invalidRange
    case invalidCount
    case noCharacterSets
    case wordlistUnavailable
    case emptyInput
    case insufficientItems
    case invalidBase64
    case invalidJSON
    case invalidInput

    var localizedStringResource: LocalizedStringResource {
        switch self {
        case .invalidRange:
            "Intent.Error.InvalidRange"
        case .invalidCount:
            "Intent.Error.InvalidCount"
        case .noCharacterSets:
            "Intent.Error.NoCharacterSets"
        case .wordlistUnavailable:
            "Intent.Error.WordlistUnavailable"
        case .emptyInput:
            "Intent.Error.EmptyInput"
        case .insufficientItems:
            "Intent.Error.InsufficientItems"
        case .invalidBase64:
            "Intent.Error.InvalidBase64"
        case .invalidJSON:
            "Intent.Error.InvalidJSON"
        case .invalidInput:
            "Intent.Error.InvalidInput"
        }
    }
}

// MARK: - Helpers

extension String {
    func capitalizingFirst() -> String {
        prefix(1).uppercased() + dropFirst()
    }
}
