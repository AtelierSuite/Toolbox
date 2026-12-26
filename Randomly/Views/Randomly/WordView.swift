import SwiftUI

struct WordView: View {

    enum WordMode: String, CaseIterable {
        case pick = "Word.Mode.Pick"
        case generate = "Word.Mode.Generate"
    }

    @State var mode: WordMode = .pick
    @State var word: String = ""
    @State var wordLength: Float = 8
    @State var words: [String] = []
    @State var isAnimating: Bool = false
    @State private var history: [ResultHistoryItem] = []

    var body: some View {
        Text(word)
            .font(.system(size: 48, weight: .heavy, design: .rounded))
            .multilineTextAlignment(.center)
            .lineLimit(2)
            .minimumScaleFactor(0.35)
            .textSelection(.enabled)
            .padding(.horizontal, 24)
            .padding(.vertical, 16)
            .contentTransition(.numericText())
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .tapToCopy(word)
        .randomlyNavigation(title: "Word.ViewTitle")
        .resultHistory($history) { item in
            animateChange {
                word = item.value
            }
        }
        .onAppear {
            perform()
        }
        .onChange(of: mode) {
            word = ""
            perform()
        }
        .toolBottomSheet(
            text: mode == .pick ? "Shared.Pick" : "Shared.Generate",
            action: perform,
            disabled: isAnimating,
            copyValue: word,
            copyDisabled: word.isEmpty
        ) {
            if mode == .generate {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Generate.Word.Length.\(String(Int(wordLength)))")
                        .font(.subheadline.weight(.medium))
                    Slider(value: $wordLength, in: 3...20, step: 1)
                }
            }
            Picker("Word.Mode", selection: $mode) {
                ForEach(WordMode.allCases, id: \.self) { wordMode in
                    Text(LocalizedStringKey(wordMode.rawValue)).tag(wordMode)
                }
            }
            .pickerStyle(.segmented)
        }
    }

    func perform() {
        switch mode {
        case .pick:
            pickWord()
        case .generate:
            generateWord()
        }
    }

    func pickWord() {
        if words.isEmpty {
            let fileName: String
            switch Locale.current.language.languageCode ?? .english {
            case .japanese:
                fileName = "Wordlist-JP"
            default:
                fileName = "Wordlist-EN"
            }
            if let path = Bundle.main.path(forResource: fileName, ofType: "txt") {
                do {
                    let wordlist = try String(contentsOfFile: path, encoding: .utf8)
                    words = wordlist.components(separatedBy: .newlines)
                } catch {
                    words.removeAll()
                }
            }
        }
        if let picked = words.randomElement() {
            animateChange {
                word = picked
            }
            history.record(picked)
        }
    }

    func generateWord() {
        let length = Int(wordLength)
        let parts = WordGenerator.parts(length: length)

        Task {
            isAnimating = true
            while !word.isEmpty {
                try? await Task.sleep(for: .milliseconds(10))
                await MainActor.run {
                    withAnimation(.default.speed(3)) {
                        word = String(word.prefix(word.count - 1))
                    }
                }
            }
            for part in parts {
                try? await Task.sleep(for: .milliseconds(30))
                await MainActor.run {
                    withAnimation(.default.speed(2)) {
                        word.append(part)
                        if word.count > length {
                            word = String(word.prefix(length))
                        }
                    }
                }
            }
            isAnimating = false
            await MainActor.run {
                history.record(word)
            }
        }
    }
}
