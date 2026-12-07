import SwiftUI
import UIKit
import UniformTypeIdentifiers

/// Demonstrates the "Printing" pattern: rendering SwiftUI content to a PDF and
/// offering it through the system share sheet (from which people can print).
struct PrintingView: View {
    @State private var generatedPDF: Data?

    var body: some View {
        Form {
            Section {
                CertificateCard()
                    .padding(.vertical)
            }

            Section {
                if let generatedPDF {
                    ShareLink(
                        item: PDFTransferable(data: generatedPDF, filename: "Certificate.pdf"),
                        preview: SharePreview("Certificate PDF")
                    ) {
                        Label("Share / Print PDF", systemImage: "printer")
                    }
                }
                Button("Generate PDF", systemImage: "doc.richtext") {
                    generatedPDF = makePDF()
                }
            } footer: {
                Text("Generate a PDF, then share it to AirPrint or save it to Files. This uses ImageRenderer and UIGraphicsPDFRenderer.")
            }
        }
    }

    @MainActor
    private func makePDF() -> Data {
        let renderer = ImageRenderer(content: CertificateCard().frame(width: 480))
        renderer.scale = 2

        let format = UIGraphicsPDFRendererFormat()
        let pdfRenderer = UIGraphicsPDFRenderer(
            bounds: CGRect(x: 0, y: 0, width: 612, height: 792),
            format: format
        )
        return pdfRenderer.pdfData { context in
            context.beginPage()
            renderer.render { _, render in
                render(context.cgContext)
            }
        }
    }
}

/// A printable certificate card used by the PDF renderer.
private struct CertificateCard: View {
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "rosette")
                .font(.system(size: 48))
                .foregroundStyle(.tint)
            Text("Certificate of Completion")
                .font(.title2.bold())
            Text("Awarded for exploring Apple Design Patterns")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            Text(Date.now, format: .dateTime.month().day().year())
                .font(.caption)
        }
        .padding(32)
        .frame(maxWidth: .infinity)
        .background(.background, in: RoundedRectangle(cornerRadius: 16))
        .overlay {
            RoundedRectangle(cornerRadius: 16).stroke(.tint, lineWidth: 2)
        }
    }
}

/// A `Transferable` wrapper that shares generated PDF data.
struct PDFTransferable: Transferable {
    let data: Data
    let filename: String

    static var transferRepresentation: some TransferRepresentation {
        DataRepresentation(exportedContentType: .pdf) { $0.data }
            .suggestedFileName { $0.filename }
    }
}

#Preview {
    NavigationStack { PrintingView() }
}
