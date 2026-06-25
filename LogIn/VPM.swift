import SwiftUI
import AVKit
import Combine

class VideoPlayerManager: ObservableObject {
    @Published var player = AVPlayer()

    private var cancellables = Set<AnyCancellable>()

    func play(url: URL) {
        let playerItem = AVPlayerItem(url: url)
        player = AVPlayer(playerItem: playerItem)

        player.actionAtItemEnd = .none

        NotificationCenter.default.publisher(for: .AVPlayerItemDidPlayToEndTime)
            .sink { _ in
                playerItem.seek(to: .zero, completionHandler: nil)
            }
            .store(in: &cancellables)

        player.play()
    }
}


struct VideoPlayerView: UIViewControllerRepresentable {
    @ObservedObject var playerManager: VideoPlayerManager

    init(playerManager: VideoPlayerManager) {
        self.playerManager = playerManager
    }

    func makeUIViewController(context: Context) -> AVPlayerViewController {
        let viewController = AVPlayerViewController()
        viewController.player = playerManager.player
        return viewController
    }

    func updateUIViewController(_ uiViewController: AVPlayerViewController, context: Context) {
    }
}

