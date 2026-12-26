import SwiftUI

struct GenerateLoremIpsumView: View {

    enum LoremMode: String, CaseIterable {
        case words = "Generate.LoremIpsum.Mode.Words"
        case sentences = "Generate.LoremIpsum.Mode.Sentences"
        case paragraphs = "Generate.LoremIpsum.Mode.Paragraphs"
    }

    @State var result: String = ""
    @State var mode: LoremMode = .sentences
    @State var count: Float = 3
    @State var isFirstGeneration: Bool = true
    @State private var history: [ResultHistoryItem] = []

    var countRange: ClosedRange<Float> {
        switch mode {
        case .words: return 1...100
        case .sentences: return 1...20
        case .paragraphs: return 1...10
        }
    }

    var body: some View {
        ScrollView {
            Text(result)
                .font(.system(size: 18, weight: .regular, design: .serif))
                .textSelection(.enabled)
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .contentTransition(.numericText())
        }
        .tapToCopy(result)
        .onChange(of: mode) {
            count = min(count, countRange.upperBound)
            regenerate()
        }
        .task {
            regenerate()
        }
        .randomlyNavigation(title: "Generate.LoremIpsum.ViewTitle")
        .resultHistory($history) { item in
            animateChange {
                result = item.value
            }
        }
        .toolBottomSheet(
            text: "Shared.Generate",
            action: regenerate,
            copyValue: result
        ) {
            Picker("Generate.LoremIpsum.Mode", selection: $mode) {
                ForEach(LoremMode.allCases, id: \.self) { loremMode in
                    Text(LocalizedStringKey(loremMode.rawValue)).tag(loremMode)
                }
            }
            .pickerStyle(.segmented)
            VStack(alignment: .leading, spacing: 4) {
                Text("Generate.LoremIpsum.Count.\(String(Int(count)))")
                    .font(.subheadline.weight(.medium))
                Slider(value: $count, in: countRange, step: 1)
            }
        }
    }

    func regenerate() {
        animateChange {
            result = generate()
        }
        history.record(result)
    }

    func generate() -> String {
        let useOpening = isFirstGeneration
        isFirstGeneration = false
        switch mode {
        case .words:
            return LoremIpsum.words(Int(count), startsWithOpening: useOpening)
        case .sentences:
            return LoremIpsum.sentences(Int(count), startsWithOpening: useOpening)
        case .paragraphs:
            return LoremIpsum.paragraphs(Int(count), startsWithOpening: useOpening)
        }
    }
}
