import SwiftUI

/// Demonstrates the "Entering Data" pattern: a form with field focus ordering,
/// inline validation, and a save action disabled until valid.
struct EnteringDataView: View {
    private enum Field: Hashable { case name, email }

    @State private var name = ""
    @State private var email = ""
    @State private var agreedToTerms = false
    @FocusState private var focusedField: Field?

    private var isEmailValid: Bool {
        let pattern = "^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"
        return email.range(of: pattern, options: .regularExpression) != nil
    }

    private var isValid: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty && isEmailValid && agreedToTerms
    }

    var body: some View {
        Form {
            Section {
                TextField("Name", text: $name)
                    .textContentType(.name)
                    .focused($focusedField, equals: .name)
                    .submitLabel(.next)
                    .onSubmit { focusedField = .email }

                TextField("Email", text: $email)
                    .keyboardType(.emailAddress)
                    .textContentType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .focused($focusedField, equals: .email)
                    .submitLabel(.done)
                if !email.isEmpty && !isEmailValid {
                    Text("Enter a valid email address.")
                        .font(.caption)
                        .foregroundStyle(.red)
                }
            } header: {
                Text("Your Details")
            }

            Section {
                Toggle("I agree to the terms", isOn: $agreedToTerms)
            }

            Section {
                Button("Save") {
                    focusedField = nil
                }
                .disabled(!isValid)
            }
        }
    }
}

#Preview {
    NavigationStack { EnteringDataView() }
}
