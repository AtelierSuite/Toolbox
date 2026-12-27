import Foundation

class NavigationManager: ObservableObject {

    @Published var randomlyTabPath: [ViewPath] = []

    #if DEBUG && ATELIER_SCREENSHOTS && targetEnvironment(simulator)
    init() {
        randomlyTabPath = ScreenshotTools.configure()
    }
    #endif

    func open(_ url: URL) {
        guard let destination = ViewPath(url: url) else { return }
        randomlyTabPath = [destination]
    }
}
