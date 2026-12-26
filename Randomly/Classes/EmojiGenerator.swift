import Foundation

enum EmojiGenerator {

    private static let emojiRanges: [ClosedRange<UInt32>] = [
        0x1F600...0x1F64F, // Emoticons
        0x1F300...0x1F5FF, // Misc Symbols and Pictographs
        0x1F680...0x1F6FF, // Transport and Map
        0x1F900...0x1F9FF, // Supplemental Symbols and Pictographs
        0x1FA00...0x1FA6F, // Chess Symbols / Extended-A
        0x1FA70...0x1FAFF, // Symbols and Pictographs Extended-A
        0x2600...0x26FF,   // Misc Symbols
        0x2700...0x27BF    // Dingbats
    ]

    static let all: [String] = emojiRanges.joined()
        .compactMap(Unicode.Scalar.init)
        .filter { $0.properties.isEmoji && !$0.properties.isEmojiModifier && $0.value > 0x238C }
        .map { String($0) }

    static func random() -> String {
        all.randomElement() ?? "😀"
    }
}
