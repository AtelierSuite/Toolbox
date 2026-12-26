import Foundation

enum WordGenerator {

    private static let vowels = [
        "a", "e", "i", "o", "u"
    ]
    private static let consonants = [
        "b", "c", "d", "f", "g", "h", "j", "k", "l", "m",
        "n", "p", "q", "r", "s", "t", "v", "w", "x", "y", "z"
    ]
    private static let startClusters = [
        "bl", "br", "ch", "cl", "cr", "dr", "fl", "fr", "gl",
        "gr", "pl", "pr", "sc", "sh", "sk", "sl", "sm", "sn",
        "sp", "st", "sw", "th", "tr", "tw", "wh", "wr"
    ]
    private static let middleClusters = [
        "ch", "ck", "gh", "ng", "ph", "sh", "ss", "st", "th"
    ]
    private static let doubleVowels = [
        "ea", "ee", "oo", "ou", "ai", "ay", "ey"
    ]

    static func parts(length: Int) -> [String] {
        var parts: [String] = []
        var lastWasVowel = false
        var currentLength = 0

        if length >= 3 && Bool.random() {
            if let cluster = startClusters.randomElement() {
                parts.append(cluster)
                currentLength += cluster.count
            }
        } else if let consonant = consonants.randomElement() {
            parts.append(consonant)
            currentLength += 1
        }

        while currentLength < length {
            let remaining = length - currentLength
            if lastWasVowel {
                appendConsonantPart(
                    &parts, &currentLength, remaining: remaining, length: length
                )
                lastWasVowel = false
            } else {
                appendVowelPart(&parts, &currentLength, remaining: remaining)
                lastWasVowel = true
            }
        }
        return parts
    }

    private static func appendConsonantPart(
        _ parts: inout [String], _ currentLength: inout Int,
        remaining: Int, length: Int
    ) {
        if remaining >= 2 && Bool.random() && currentLength < length - 1,
           let cluster = middleClusters.randomElement() {
            let part = String(cluster.prefix(min(cluster.count, remaining)))
            parts.append(part)
            currentLength += part.count
        } else if let consonant = consonants.randomElement() {
            parts.append(consonant)
            currentLength += 1
        }
    }

    private static func appendVowelPart(
        _ parts: inout [String], _ currentLength: inout Int, remaining: Int
    ) {
        if remaining >= 2 && Int.random(in: 1...10) <= 3,
           let doubleVowel = doubleVowels.randomElement() {
            let part = String(doubleVowel.prefix(min(doubleVowel.count, remaining)))
            parts.append(part)
            currentLength += part.count
        } else if let vowel = vowels.randomElement() {
            parts.append(vowel)
            currentLength += 1
        }
    }
}
