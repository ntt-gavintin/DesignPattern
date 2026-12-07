import SwiftUI
import StoreKit

/// Demonstrates the "Ratings and reviews" pattern: an in-app star rating
/// with an optional system review prompt via `RequestReviewAction`.
struct RatingsView: View {
    @Environment(\.requestReview) private var requestReview
    @State private var rating = 0
    @State private var didSubmit = false

    var body: some View {
        Form {
            Section("How would you rate us?") {
                HStack(spacing: 8) {
                    ForEach(1...5, id: \.self) { value in
                        Button {
                            rating = value
                            didSubmit = false
                        } label: {
                            Image(systemName: value <= rating ? "star.fill" : "star")
                                .font(.title)
                                .foregroundStyle(value <= rating ? .yellow : .secondary)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.vertical, 4)
            }

            Section {
                Button("Submit Rating") {
                    didSubmit = true
                    if rating >= 4 { requestReview() }
                }
                .disabled(rating == 0)

                if didSubmit {
                    Label("Thanks for your feedback!", systemImage: "heart.fill")
                        .foregroundStyle(.pink)
                }
            } footer: {
                Text("Ratings of 4–5 stars may show the system review prompt.")
            }
        }
    }
}

#Preview {
    NavigationStack { RatingsView() }
}
