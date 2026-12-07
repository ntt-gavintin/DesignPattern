import SwiftUI

/// Demonstrates the "Managing accounts" pattern: a signed-out state with a
/// sign-in form and a signed-in profile with a destructive sign-out.
struct ManagingAccountsView: View {
    @State private var isSignedIn = false
    @State private var email = ""
    @State private var password = ""

    var body: some View {
        if isSignedIn {
            signedInProfile
        } else {
            signInForm
        }
    }

    private var signInForm: some View {
        Form {
            Section {
                TextField("Email", text: $email)
                    .keyboardType(.emailAddress)
                    .textContentType(.username)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                SecureField("Password", text: $password)
                    .textContentType(.password)
            } header: {
                Text("Sign In")
            }

            Section {
                Button("Sign In") {
                    withAnimation { isSignedIn = true }
                }
                .disabled(email.isEmpty || password.isEmpty)
            }

            Section {
                Button("Create Account") {}
            }
        }
    }

    private var signedInProfile: some View {
        List {
            Section {
                HStack(spacing: 16) {
                    Image(systemName: "person.crop.circle.fill")
                        .font(.system(size: 56))
                        .foregroundStyle(.tint)
                    VStack(alignment: .leading, spacing: 2) {
                        Text(email.isEmpty ? "you@example.com" : email).font(.headline)
                        Text("Signed In").font(.caption).foregroundStyle(.green)
                    }
                }
                .padding(.vertical, 4)
            }

            Section("Account") {
                LabeledContent("Plan", value: "Apple Design+")
                LabeledContent("Member Since", value: "2026")
            }

            Section {
                Button("Sign Out", role: .destructive) {
                    withAnimation {
                        isSignedIn = false
                        email = ""
                        password = ""
                    }
                }
            }
        }
    }
}

#Preview {
    NavigationStack { ManagingAccountsView() }
}
