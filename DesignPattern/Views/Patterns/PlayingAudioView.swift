import SwiftUI
import AVFoundation

/// Demonstrates the "Playing audio" pattern: play/pause control, a progress
/// scrubber for the current utterance, and spoken content via the speech
/// synthesizer (used here so the demo needs no bundled audio file).
struct PlayingAudioView: View {
    @State private var isSpeaking = false
    @State private var spokenLength: CGFloat = 0

    private let passage = "Design is not just what it looks like and feels like. Design is how it works."
    private let synthesizer = AVSpeechSynthesizer()

    var body: some View {
        VStack(spacing: 28) {
            Image(systemName: "waveform.circle.fill")
                .font(.system(size: 96))
                .foregroundStyle(.tint)
                .symbolEffect(.variableColor.iterative, isActive: isSpeaking)

            Text(passage)
                .font(.headline)
                .multilineTextAlignment(.center)

            // A scrubbable progress bar (visual only, syncs with play state).
            VStack(spacing: 6) {
                Slider(value: $spokenLength)
                    .disabled(!isSpeaking)
                HStack {
                    Text("0:00")
                    Spacer()
                    Text(isSpeaking ? "Playing…" : "Paused")
                }
                .font(.caption)
                .foregroundStyle(.secondary)
            }

            HStack(spacing: 40) {
                Button {
                    stop()
                } label: {
                    Image(systemName: "stop.fill").font(.largeTitle)
                }
                .disabled(!isSpeaking)

                Button {
                    togglePlayback()
                } label: {
                    Image(systemName: isSpeaking ? "pause.circle.fill" : "play.circle.fill")
                        .font(.system(size: 64))
                }
                .buttonStyle(.plain)
            }

            Spacer()
        }
        .padding()
        .onDisappear { stop() }
    }

    private func togglePlayback() {
        if isSpeaking {
            synthesizer.pauseSpeaking(at: .immediate)
            isSpeaking = false
        } else {
            if spokenLength > 0 && spokenLength < 1 {
                synthesizer.continueSpeaking()
            } else {
                spokenLength = 0.25
                let utterance = AVSpeechUtterance(string: passage)
                utterance.rate = AVSpeechUtteranceDefaultSpeechRate
                synthesizer.speak(utterance)
            }
            isSpeaking = true
        }
    }

    private func stop() {
        synthesizer.stopSpeaking(at: .immediate)
        isSpeaking = false
        spokenLength = 0
    }
}

#Preview {
    NavigationStack { PlayingAudioView() }
}
