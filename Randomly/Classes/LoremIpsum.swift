import Foundation

enum LoremIpsum {

    private static let vocabulary: [String] = [
        "lorem", "ipsum", "dolor", "sit", "amet", "consectetur", "adipiscing", "elit",
        "sed", "do", "eiusmod", "tempor", "incididunt", "ut", "labore", "et", "dolore",
        "magna", "aliqua", "enim", "ad", "minim", "veniam", "quis", "nostrud",
        "exercitation", "ullamco", "laboris", "nisi", "aliquip", "ex", "ea", "commodo",
        "consequat", "duis", "aute", "irure", "in", "reprehenderit", "voluptate",
        "velit", "esse", "cillum", "fugiat", "nulla", "pariatur", "excepteur", "sint",
        "occaecat", "cupidatat", "non", "proident", "sunt", "culpa", "qui", "officia",
        "deserunt", "mollit", "anim", "id", "est", "laborum", "at", "vero", "eos",
        "accusamus", "iusto", "odio", "dignissimos", "ducimus", "blanditiis",
        "praesentium", "voluptatum", "deleniti", "atque", "corrupti", "quos", "dolores",
        "quas", "molestias", "excepturi", "obcaecati", "cupiditate", "provident",
        "similique", "mollitia", "animi", "perspiciatis", "unde", "omnis", "iste",
        "natus", "error", "voluptatem", "accusantium", "doloremque", "laudantium",
        "totam", "rem", "aperiam", "eaque", "ipsa", "quae", "ab", "illo", "inventore",
        "veritatis", "quasi", "architecto", "beatae", "vitae", "dicta", "explicabo",
        "nemo", "ipsam", "voluptas", "aspernatur", "aut", "odit", "fugit",
        "consequuntur", "magni", "dolorem", "porro", "quisquam", "nihil", "impedit",
        "quo", "minus", "quod", "maxime", "placeat", "facere", "possimus", "assumenda",
        "repellendus", "temporibus", "quibusdam", "illum", "fugiam", "ratione",
        "voluptatibus", "maiores", "alias", "perferendis", "doloribus", "asperiores",
        "repellat", "nesciunt", "neque", "corporis", "suscipit", "laboriosam",
        "consequatur", "vel", "illum", "dolore", "eu", "recusandae", "itaque",
        "earum", "rerum", "hic", "tenetur", "sapiente", "delectus", "reiciendis",
        "voluptatibus", "maiores", "numquam", "eius", "modi", "tempora", "incidunt",
        "magnam", "aliquam", "quaerat"
    ]

    // swiftlint:disable:next line_length
    private static let classicOpening = "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua."

    static func words(_ count: Int, startsWithOpening: Bool) -> String {
        guard startsWithOpening else { return capitalized(randomWords(count)) + "." }
        let openingWords = classicOpening
            .replacingOccurrences(of: ".", with: "")
            .replacingOccurrences(of: ",", with: "")
            .components(separatedBy: " ")
        let extraWords = randomWords(max(count - openingWords.count, 0))
        return (openingWords.prefix(count) + extraWords).joined(separator: " ") + "."
    }

    static func sentences(_ count: Int, startsWithOpening: Bool) -> String {
        let opening = startsWithOpening ? [classicOpening] : []
        return (opening + (opening.count..<count).map { _ in sentence() }).joined(separator: " ")
    }

    static func paragraphs(_ count: Int, startsWithOpening: Bool) -> String {
        (0..<count)
            .map { sentences(Int.random(in: 3...6), startsWithOpening: startsWithOpening && $0 == 0) }
            .joined(separator: "\n\n")
    }

    private static func sentence() -> String {
        capitalized(randomWords(Int.random(in: 5...15))) + "."
    }

    private static func randomWords(_ count: Int) -> [String] {
        (0..<count).map { _ in vocabulary.randomElement()! }
    }

    private static func capitalized(_ words: [String]) -> String {
        let text = words.joined(separator: " ")
        return text.prefix(1).uppercased() + text.dropFirst()
    }
}
