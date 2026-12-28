import SwiftUI
import Charts

struct RandomPieChartView: View {

    // Charts crashes if a pie animates in from no data
    @State var dataPoints: [ChartDataPoint] = Self.randomDataPoints(count: 5)
    @State var sliceCount: Float = 5

    var body: some View {
        Chart(dataPoints) { point in
            SectorMark(
                angle: .value("Chart.Value", point.value),
                innerRadius: .ratio(0.4),
                angularInset: 1.5
            )
            .foregroundStyle(point.color)
            .annotation(position: .overlay) {
                Text(point.label)
                    .font(.caption2)
                    .bold()
                    .foregroundStyle(.white)
            }
        }
        .frame(height: 280)
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .randomlyNavigation(title: "Chart.Pie.ViewTitle")
        .toolBottomSheet(
            text: "Shared.Generate",
            action: regenerate,
            copyValue: percentages
        ) {
            VStack(alignment: .leading, spacing: 4) {
                Text("Chart.SliceCount.\(String(Int(sliceCount)))")
                    .font(.subheadline.weight(.medium))
                Slider(value: $sliceCount, in: 2...10, step: 1)
            }
        }
    }

    var percentages: String {
        let total = dataPoints.reduce(0) { $0 + $1.value }
        return dataPoints
            .map { "\($0.label): \(Int(($0.value / total * 100).rounded()))%" }
            .joined(separator: ", ")
    }

    func regenerate() {
        animateChange {
            dataPoints = Self.randomDataPoints(count: Int(sliceCount))
        }
    }

    static func randomDataPoints(count: Int) -> [ChartDataPoint] {
        #if DEBUG && ATELIER_SCREENSHOTS && targetEnvironment(simulator)
        ScreenshotTools.points(count: count)
        #else
        (0..<count).map { index in
            ChartDataPoint(
                label: String(UnicodeScalar(65 + index)!),
                value: Double.random(in: 5...50),
                color: ChartDataPoint.chartColors[index % ChartDataPoint.chartColors.count]
            )
        }
        #endif
    }
}
