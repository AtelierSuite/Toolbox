import Foundation

enum CoordinateGenerator {

    private static let landRegions: [(latRange: ClosedRange<Double>, lonRange: ClosedRange<Double>)] = [
        // North America
        (15...72, -168...(-52)),
        // South America
        (-56...13, -82...(-34)),
        // Europe
        (36...71, -10...40),
        // Africa
        (-35...37, -18...52),
        // Asia
        (-10...77, 26...180),
        // Australia/Oceania
        (-47...(-10), 113...180),
        // Additional Asia/Russia
        (40...77, -180...(-130))
    ]

    static func random() -> (latitude: Double, longitude: Double) {
        guard Double.random(in: 0...1) < 0.8, let region = landRegions.randomElement() else {
            return (Double.random(in: -90...90), Double.random(in: -180...180))
        }
        return (Double.random(in: region.latRange), Double.random(in: region.lonRange))
    }

    static func text(latitude: Double, longitude: Double) -> String {
        String(format: "%.6f, %.6f", latitude, longitude)
    }
}
