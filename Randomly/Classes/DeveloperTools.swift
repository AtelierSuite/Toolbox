import Foundation

enum DeveloperTools {

    static func base64Decode(_ text: String) -> String? {
        let compact = text.components(separatedBy: .whitespacesAndNewlines).joined()
        guard let data = Data(base64Encoded: compact) else { return nil }
        return String(data: data, encoding: .utf8)
    }

    static func urlEncode(_ text: String) -> String {
        let allowed = CharacterSet.urlQueryAllowed.subtracting(CharacterSet(charactersIn: "!$&'()*+,;=:@/?"))
        return text.addingPercentEncoding(withAllowedCharacters: allowed) ?? text
    }

    static func formatJSON(_ text: String, indent: Int) throws -> String {
        let json: Any
        do {
            json = try JSONSerialization.jsonObject(with: Data(text.utf8))
        } catch {
            // Curly quotes are legal inside strings, so only straighten them when the original doesn't parse
            json = try JSONSerialization.jsonObject(with: Data(straightenQuotes(text).utf8))
        }
        let formatted = try JSONSerialization.data(
            withJSONObject: json,
            options: [.prettyPrinted, .sortedKeys, .withoutEscapingSlashes]
        )
        let result = String(data: formatted, encoding: .utf8) ?? ""
        guard indent == 4 else { return result }
        return result.components(separatedBy: "\n")
            .map { line in line.prefix(while: { $0 == " " }) + line }
            .joined(separator: "\n")
    }

    private static func straightenQuotes(_ text: String) -> String {
        text
            .replacingOccurrences(of: "\u{201C}", with: "\"")
            .replacingOccurrences(of: "\u{201D}", with: "\"")
            .replacingOccurrences(of: "\u{2018}", with: "'")
            .replacingOccurrences(of: "\u{2019}", with: "'")
    }
}
