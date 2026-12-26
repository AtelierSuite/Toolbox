import SwiftUI

struct PickEmojiView: View {

    @State var result: String = ""
    @State private var history: [ResultHistoryItem] = []

    var body: some View {
        VStack(alignment: .center, spacing: 8.0) {
            Spacer()
            LargeDisplayTextView(result, fontSize: 200)
            Spacer()
        }
        .task {
            regenerate()
        }
        .randomlyNavigation(title: "Select.Emoji.ViewTitle")
        .resultHistory($history) { item in
            animateChange {
                result = item.value
            }
        }
        .toolBottomSheet(
            text: "Shared.Pick",
            action: regenerate,
            copyValue: result
        )
    }

    func regenerate() {
        animateChange {
            result = EmojiGenerator.random()
        }
        history.record(result)
    }
}
