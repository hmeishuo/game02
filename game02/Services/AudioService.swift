import AVFoundation
import Foundation

enum AudioTrack {
    case menu
    case gameplay

    var fileName: String {
        switch self {
        case .menu:
            return "bgm_menu"
        case .gameplay:
            return "bgm_gameplay"
        }
    }
}

@MainActor
final class AudioService {
    private var player: AVAudioPlayer?
    private(set) var isEnabled = true
    private(set) var currentTrack: AudioTrack?

    func setEnabled(_ enabled: Bool) {
        isEnabled = enabled
        if enabled {
            if let track = currentTrack {
                play(track)
            }
        } else {
            player?.stop()
        }
    }

    func play(_ track: AudioTrack) {
        currentTrack = track
        guard isEnabled else { return }
        guard let url = Bundle.main.url(forResource: track.fileName, withExtension: "mp3") else { return }

        do {
            player = try AVAudioPlayer(contentsOf: url)
            player?.numberOfLoops = -1
            player?.volume = 0.7
            player?.prepareToPlay()
            player?.play()
        } catch {
            player = nil
        }
    }
}
