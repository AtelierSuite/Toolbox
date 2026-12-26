import SwiftUI

struct FormatJSONView: View {

    @State var inputText: String = ""
    @State var result: String = ""
    @State var indentSize: Int = 2
    @State var errorMessage: String?

    var body: some View {
        PasteToolView(
            placeholder: "Developer.FormatJSON.Placeholder",
            inputText: $inputText,
            result: $result,
            errorMessage: errorMessage
        )
        .onChange(of: indentSize) {
            if !inputText.isEmpty {
                formatJSON()
            }
        }
        .randomlyNavigation(title: "Developer.FormatJSON.ViewTitle")
        .toolBottomSheet(
            text: "Developer.FormatJSON.Action",
            action: formatJSON,
            disabled: inputText.isEmpty,
            copyValue: result,
            copyDisabled: result.isEmpty,
            pasteAction: {
                if let string = UIPasteboard.general.string {
                    inputText = string
                    formatJSON()
                }
            },
            config: {
                Picker("Developer.FormatJSON.Indent", selection: $indentSize) {
                    Text("Developer.FormatJSON.Indent.2").tag(2)
                    Text("Developer.FormatJSON.Indent.4").tag(4)
                }
                .pickerStyle(.segmented)
            }
        )
    }

    func formatJSON() {
        errorMessage = nil
        do {
            let formatted = try DeveloperTools.formatJSON(inputText, indent: indentSize)
            animateChange {
                result = formatted
            }
        } catch {
            animateChange {
                result = ""
                errorMessage = error.localizedDescription
            }
        }
    }
}
