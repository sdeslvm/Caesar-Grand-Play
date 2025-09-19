import SwiftUI

protocol ProgressDisplayable {
    var progressPercentage: Int { get }
}

protocol BackgroundProviding {
    associatedtype BackgroundContent: View
    func makeBackground() -> BackgroundContent
}

// Modern animated loading screen with a spinning gradient ring and animated percentage
struct CaesarLoadingOverlay: View, ProgressDisplayable {
    let progress: Double
    @State private var animate = false
    var progressPercentage: Int { Int(progress * 100) }

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(hex: "#0F2027"),
                    Color(hex: "#2C5364"),
                    Color(hex: "#00D2FF"),
                    Color(hex: "#FF6A00")
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 32) {
                Spacer()
                ZStack {
                    // Spinning gradient ring
                    Circle()
                        .trim(from: 0, to: CGFloat(progress))
                        .stroke(
                            AngularGradient(
                                gradient: Gradient(colors: [
                                    Color(hex: "#00D2FF"),
                                    Color(hex: "#FF6A00"),
                                    Color(hex: "#FF0080"),
                                    Color(hex: "#7928CA"),
                                    Color(hex: "#00D2FF")
                                ]),
                                center: .center
                            ),
                            style: StrokeStyle(lineWidth: 14, lineCap: .round)
                        )
                        .rotationEffect(.degrees(animate ? 360 : 0))
                        .frame(width: 120, height: 120)
                        .shadow(color: Color(hex: "#00D2FF").opacity(0.3), radius: 18)
                        .animation(
                            Animation.linear(duration: 1.2).repeatForever(autoreverses: false),
                            value: animate
                        )
                        .onAppear { animate = true }

                    // Percentage text
                    Text("\(progressPercentage)%")
                        .font(.system(size: 36, weight: .bold, design: .rounded))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [Color(hex: "#FF6A00"), Color(hex: "#00D2FF")],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .shadow(color: Color.black.opacity(0.2), radius: 4, y: 2)
                }

                Text("Loading, please wait...")
                    .font(.system(size: 22, weight: .medium, design: .rounded))
                    .foregroundColor(.white)
                    .shadow(color: Color.black.opacity(0.15), radius: 2, y: 1)

                Spacer()
            }
            .padding(.horizontal, 24)
        }
    }
}

// Optional: Modern background view
struct CaesarBackground: View, BackgroundProviding {
    func makeBackground() -> some View {
        LinearGradient(
            gradient: Gradient(colors: [
                Color(hex: "#0F2027"),
                Color(hex: "#2C5364"),
                Color(hex: "#00D2FF"),
                Color(hex: "#FF6A00")
            ]),
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
    }

    var body: some View {
        makeBackground()
    }
}

// Preview
#Preview("Modern Loading") {
    CaesarLoadingOverlay(progress: 0.65)
}
