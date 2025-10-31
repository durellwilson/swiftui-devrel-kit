import SwiftUI

/// Live code preview component
public struct LivePreview<Content: View>: View {
    let content: Content
    @State private var showCode = false
    
    public init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }
    
    public var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text("Live Preview")
                    .font(.headline)
                Spacer()
                Button(showCode ? "Hide Code" : "Show Code") {
                    showCode.toggle()
                }
                .buttonStyle(.bordered)
            }
            .padding()
            .background(Color(.systemGray6))
            
            content
                .frame(maxWidth: .infinity, maxHeight: 300)
                .background(Color(.systemBackground))
            
            if showCode {
                CodeBlock("""
                // SwiftUI Code
                struct ContentView: View {
                    var body: some View {
                        // Your preview content
                    }
                }
                """)
            }
        }
        .cornerRadius(12)
        .shadow(radius: 4)
    }
}
