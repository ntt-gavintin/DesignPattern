import SwiftUI
import AVKit

/// Demonstrates the "Video playing" pattern using the system `VideoPlayer`
/// from AVKit with standard transport controls.
struct VideoView: View {
    @State private var player = AVPlayer(
        url: URL(string: "https://devstreaming-cdn.apple.com/videos/streaming/examples/img_bipbop_adv_example_ts/master.m3u8")!
    )

    var body: some View {
        VStack(spacing: 16) {
            VideoPlayer(player: player)
                .aspectRatio(16/9, contentMode: .fit)
                .clipShape(RoundedRectangle(cornerRadius: 16))

            Text("VideoPlayer provides standard transport controls like play, pause, scrubbing, and full-screen. This streams Apple's public sample HLS video.")
                .font(.footnote)
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity, alignment: .leading)

            Spacer()
        }
        .padding()
        .onAppear { player.play() }
        .onDisappear { player.pause() }
    }
}

#Preview {
    NavigationStack { VideoView() }
}
