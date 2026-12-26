import Foundation

enum DeveloperTools {

    static func base64Decode(_ text: String) -> String? {
        let compact = text.components(separatedBy: .whitespacesAndNewlines).joined()
        guard let data = Data(base64Encoded: compact) else { return nil }
        return String(data: data, encoding: .utf8)
    }
}
