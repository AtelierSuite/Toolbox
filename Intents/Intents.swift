import AppIntents
import Foundation

// MARK: - Generate Number in Range

struct GenerateNumberInRange: AppIntent {
    static var title: LocalizedStringResource { "Intent.GenerateNumber.Title" }
    static var description: IntentDescription { "Intent.GenerateNumber.Description" }

    @Parameter(title: "Intent.GenerateNumber.Minimum", default: 1)
    var minimum: Int

    @Parameter(title: "Intent.GenerateNumber.Maximum", default: 100)
    var maximum: Int

    func perform() async throws -> some IntentResult & ReturnsValue<Int> {
        guard maximum >= minimum else {
            throw IntentError.invalidRange
        }
        let result = Int.random(in: minimum...maximum)
        return .result(value: result)
    }
}

// MARK: - Generate Word with Length

struct GenerateWord: AppIntent {
    static var title: LocalizedStringResource { "Intent.GenerateWord.Title" }
    static var description: IntentDescription { "Intent.GenerateWord.Description" }

    @Parameter(title: "Intent.GenerateWord.Length", default: 8, inclusiveRange: (3, 20))
    var length: Int

    func perform() async throws -> some IntentResult & ReturnsValue<String> {
        return .result(value: String(WordGenerator.parts(length: length).joined().prefix(length)))
    }
}

// MARK: - Generate Lorem Ipsum

enum LoremIpsumMode: String, AppEnum {
    case words
    case sentences
    case paragraphs

    static var typeDisplayRepresentation: TypeDisplayRepresentation { "Intent.LoremIpsum.Mode" }
    static var caseDisplayRepresentations: [LoremIpsumMode: DisplayRepresentation] {
        [
            .words: "Intent.LoremIpsum.Mode.Words",
            .sentences: "Intent.LoremIpsum.Mode.Sentences",
            .paragraphs: "Intent.LoremIpsum.Mode.Paragraphs"
        ]
    }
}

struct GenerateLoremIpsum: AppIntent {
    static var title: LocalizedStringResource { "Intent.GenerateLoremIpsum.Title" }
    static var description: IntentDescription { "Intent.GenerateLoremIpsum.Description" }

    @Parameter(title: "Intent.GenerateLoremIpsum.Mode", default: .sentences)
    var mode: LoremIpsumMode

    @Parameter(title: "Intent.GenerateLoremIpsum.Count", default: 3, inclusiveRange: (1, 100))
    var count: Int

    func perform() async throws -> some IntentResult & ReturnsValue<String> {
        switch mode {
        case .words:
            return .result(value: LoremIpsum.words(count, startsWithOpening: true))
        case .sentences:
            return .result(value: LoremIpsum.sentences(count, startsWithOpening: true))
        case .paragraphs:
            return .result(value: LoremIpsum.paragraphs(count, startsWithOpening: true))
        }
    }
}

// MARK: - Generate Password

struct GeneratePassword: AppIntent {
    static var title: LocalizedStringResource { "Intent.GeneratePassword.Title" }
    static var description: IntentDescription { "Intent.GeneratePassword.Description" }

    @Parameter(title: "Intent.GeneratePassword.MinLength", default: 8, inclusiveRange: (8, 128))
    var minLength: Int

    @Parameter(title: "Intent.GeneratePassword.MaxLength", default: 20, inclusiveRange: (8, 128))
    var maxLength: Int

    @Parameter(title: "Intent.GeneratePassword.Uppercase", default: true)
    var useUppercase: Bool

    @Parameter(title: "Intent.GeneratePassword.Lowercase", default: true)
    var useLowercase: Bool

    @Parameter(title: "Intent.GeneratePassword.Numbers", default: true)
    var useNumbers: Bool

    @Parameter(title: "Intent.GeneratePassword.Symbols", default: true)
    var useSymbols: Bool

    private static let lowercaseChars = "abcdefghijklmnopqrstuvwxyz"
    private static let uppercaseChars = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
    private static let numberChars = "0123456789"
    private static let symbolChars = ".!-#$"

    func perform() async throws -> some IntentResult & ReturnsValue<String> {
        guard maxLength >= minLength else {
            throw IntentError.invalidRange
        }
        guard useUppercase || useLowercase || useNumbers || useSymbols else {
            throw IntentError.noCharacterSets
        }

        var chars = ""
        var requiredSets: [String] = []
        if useUppercase {
            chars += Self.uppercaseChars
            requiredSets.append(Self.uppercaseChars)
        }
        if useLowercase {
            chars += Self.lowercaseChars
            requiredSets.append(Self.lowercaseChars)
        }
        if useNumbers {
            chars += Self.numberChars
            requiredSets.append(Self.numberChars)
        }
        if useSymbols {
            chars += Self.symbolChars
            requiredSets.append(Self.symbolChars)
        }

        var password: String
        repeat {
            let length = Int.random(in: minLength...maxLength)
            password = String((0..<length).compactMap { _ in chars.randomElement() })
        } while !requiredSets.allSatisfy({ set in
            password.contains(where: { set.contains($0) })
        })

        return .result(value: password)
    }
}

// MARK: - Generate Colors

struct GenerateColor: AppIntent {
    static var title: LocalizedStringResource { "Intent.GenerateColor.Title" }
    static var description: IntentDescription { "Intent.GenerateColor.Description" }

    func perform() async throws -> some IntentResult & ReturnsValue<String> {
        let red = Int.random(in: 0..<255)
        let green = Int.random(in: 0..<255)
        let blue = Int.random(in: 0..<255)
        let hex = String(format: "#%02X%02X%02X", red, green, blue)
        return .result(value: hex)
    }
}

// MARK: - Generate Coordinates

struct GenerateCoordinates: AppIntent {
    static var title: LocalizedStringResource { "Intent.GenerateCoordinates.Title" }
    static var description: IntentDescription { "Intent.GenerateCoordinates.Description" }

    func perform() async throws -> some IntentResult & ReturnsValue<String> {
        let coordinate = CoordinateGenerator.random()
        return .result(value: CoordinateGenerator.text(
            latitude: coordinate.latitude, longitude: coordinate.longitude
        ))
    }
}

// MARK: - Select Letter

struct SelectLetter: AppIntent {
    static var title: LocalizedStringResource { "Intent.SelectLetter.Title" }
    static var description: IntentDescription { "Intent.SelectLetter.Description" }

    func perform() async throws -> some IntentResult & ReturnsValue<String> {
        let letterIndex = Int.random(in: 0...25)
        let letter = String(Character(UnicodeScalar(65 + letterIndex)!))
        return .result(value: letter)
    }
}

// MARK: - Select Word

struct SelectWord: AppIntent {
    static var title: LocalizedStringResource { "Intent.SelectWord.Title" }
    static var description: IntentDescription { "Intent.SelectWord.Description" }

    func perform() async throws -> some IntentResult & ReturnsValue<String> {
        guard let path = Bundle.main.path(forResource: "Wordlist-EN", ofType: "txt"),
              let wordlist = try? String(contentsOfFile: path, encoding: .utf8) else {
            throw IntentError.wordlistUnavailable
        }
        let words = wordlist.components(separatedBy: .newlines).filter { !$0.isEmpty }
        guard let word = words.randomElement() else {
            throw IntentError.wordlistUnavailable
        }
        return .result(value: word)
    }
}

// MARK: - Select Emoji

struct SelectEmoji: AppIntent {
    static var title: LocalizedStringResource { "Intent.SelectEmoji.Title" }
    static var description: IntentDescription { "Intent.SelectEmoji.Description" }

    func perform() async throws -> some IntentResult & ReturnsValue<String> {
        return .result(value: EmojiGenerator.random())
    }
}

// MARK: - Select Date

struct SelectDate: AppIntent {
    static var title: LocalizedStringResource { "Intent.SelectDate.Title" }
    static var description: IntentDescription { "Intent.SelectDate.Description" }

    @Parameter(title: "Intent.SelectDate.StartDate")
    var startDate: Date?

    @Parameter(title: "Intent.SelectDate.EndDate")
    var endDate: Date?

    func perform() async throws -> some IntentResult & ReturnsValue<Date> {
        let start = startDate ?? Date(timeIntervalSince1970: 885686400)
        let end = endDate ?? Date()
        guard end > start else {
            throw IntentError.invalidRange
        }
        let randomInterval = TimeInterval.random(in: start.timeIntervalSince1970...end.timeIntervalSince1970)
        let result = Date(timeIntervalSince1970: randomInterval)
        return .result(value: result)
    }
}

// MARK: - Select Time

struct SelectTime: AppIntent {
    static var title: LocalizedStringResource { "Intent.SelectTime.Title" }
    static var description: IntentDescription { "Intent.SelectTime.Description" }

    func perform() async throws -> some IntentResult & ReturnsValue<String> {
        let randomHour = Int.random(in: 0...23)
        let randomMinute = Int.random(in: 0...59)

        let calendar = Calendar.current
        var components = calendar.dateComponents([.year, .month, .day], from: Date())
        components.hour = randomHour
        components.minute = randomMinute
        components.second = 0

        let date = calendar.date(from: components) ?? Date()
        let formatter = DateFormatter()
        formatter.dateStyle = .none
        formatter.timeStyle = .short
        return .result(value: formatter.string(from: date))
    }
}

// SelectCountry, CountryData, RandomlyShortcuts, IntentError, and helpers
// are in IntentsSupport.swift
