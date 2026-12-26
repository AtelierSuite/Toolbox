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
}
