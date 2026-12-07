import SwiftUI
import UniformTypeIdentifiers

/// Demonstrates the "File management" pattern using the document-based
/// `.fileImporter` and `.fileExporter` APIs.
struct FileManagementView: View {
    @State private var importedText = ""
    @State private var draftText = "Edit me, then export this file."
    @State private var isImporting = false
    @State private var isExporting = false
    @State private var status: String?

    var body: some View {
        Form {
            Section("Open a File") {
                Button("Import Text File", systemImage: "folder") {
                    isImporting = true
                }
                if !importedText.isEmpty {
                    Text(importedText)
                        .font(.callout)
                        .foregroundStyle(.secondary)
                        .lineLimit(5)
                }
            }

            Section("Save a File") {
                TextEditor(text: $draftText)
                    .frame(minHeight: 100)
                Button("Export as .txt", systemImage: "square.and.arrow.down") {
                    isExporting = true
                }
            }

            if let status {
                Section {
                    Label(status, systemImage: "checkmark.circle.fill")
                        .foregroundStyle(.green)
                }
            }
        }
        .fileImporter(isPresented: $isImporting, allowedContentTypes: [.plainText]) { result in
            handleImport(result)
        }
        .fileExporter(
            isPresented: $isExporting,
            document: TextDocument(text: draftText),
            contentType: .plainText,
            defaultFilename: "MyNote"
        ) { result in
            if case .success = result {
                status = "File saved to Files."
            }
        }
    }

    private func handleImport(_ result: Result<URL, Error>) {
        guard case .success(let url) = result else { return }
        let didAccess = url.startAccessingSecurityScopedResource()
        defer { if didAccess { url.stopAccessingSecurityScopedResource() } }
        if let data = try? Data(contentsOf: url), let text = String(data: data, encoding: .utf8) {
            importedText = text
            status = "File imported."
        }
    }
}

/// A minimal `FileDocument` for exporting plain text.
struct TextDocument: FileDocument {
    static var readableContentTypes: [UTType] { [.plainText] }
    var text: String

    init(text: String) { self.text = text }

    init(configuration: ReadConfiguration) throws {
        if let data = configuration.file.regularFileContents {
            text = String(decoding: data, as: UTF8.self)
        } else {
            text = ""
        }
    }

    func fileWrapper(configuration: WriteConfiguration) throws -> FileWrapper {
        FileWrapper(regularFileWithContents: Data(text.utf8))
    }
}

#Preview {
    NavigationStack { FileManagementView() }
}
