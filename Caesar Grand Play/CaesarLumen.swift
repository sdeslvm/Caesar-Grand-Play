import Foundation
import SwiftUI

struct CaesarEntryScreen: View {
    @StateObject private var loader: CaesarWebLoader

    init(loader: CaesarWebLoader) {
        _loader = StateObject(wrappedValue: loader)
    }

    var body: some View {
        ZStack {
            CaesarWebViewBox(loader: loader)
                .opacity(loader.state == .finished ? 1 : 0.5)
            switch loader.state {
            case .progressing(let percent):
                CaesarProgressIndicator(value: percent)
            case .failure(let err):
                CaesarErrorIndicator(err: err)  // err теперь String
            case .noConnection:
                CaesarOfflineIndicator()
            default:
                EmptyView()
            }
        }
    }
}

private struct CaesarProgressIndicator: View {
    let value: Double
    var body: some View {
        GeometryReader { geo in
            CaesarLoadingOverlay(progress: value)
                .frame(width: geo.size.width, height: geo.size.height)
                .background(Color.black)
        }
    }
}

private struct CaesarErrorIndicator: View {
    let err: String  // было Error, стало String
    var body: some View {
        Text("Ошибка: \(err)").foregroundColor(.red)
    }
}

private struct CaesarOfflineIndicator: View {
    var body: some View {
        Text("Нет соединения").foregroundColor(.gray)
    }
}

