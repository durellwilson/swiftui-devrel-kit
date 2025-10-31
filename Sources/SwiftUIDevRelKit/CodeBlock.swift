import SwiftUI

/// Syntax-highlighted code block for documentation
public struct CodeBlock: View {
    let code: String
    let language: String
    
    public init(_ code: String, language: String = "swift") {
        self.code = code
        self.language = language
    }
    
    public var body: some View {
        ScrollView(.horizontal) {
            Text(code)
                .font(.system(.body, design: .monospaced))
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(8)
        }
        .overlay(alignment: .topTrailing) {
            Button(action: copyCode) {
                Image(systemName: "doc.on.doc")
                    .padding(8)
            }
        }
    }
    
    private func copyCode() {
        #if os(iOS)
        UIPasteboard.general.string = code
        #elseif os(macOS)
        NSPasteboard.general.setString(code, forType: .string)
        #endif
    }
}
