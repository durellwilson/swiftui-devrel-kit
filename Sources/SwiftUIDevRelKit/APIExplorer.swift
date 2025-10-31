import SwiftUI

/// Interactive API documentation explorer
public struct APIExplorer: View {
    @State private var endpoint = ""
    @State private var method = "GET"
    @State private var response = ""
    @State private var isLoading = false
    
    public init() {}
    
    public var body: some View {
        VStack(spacing: 16) {
            Text("API Explorer")
                .font(.title.bold())
            
            HStack {
                Picker("Method", selection: $method) {
                    Text("GET").tag("GET")
                    Text("POST").tag("POST")
                    Text("PUT").tag("PUT")
                    Text("DELETE").tag("DELETE")
                }
                .pickerStyle(.segmented)
                .frame(width: 200)
                
                TextField("Endpoint URL", text: $endpoint)
                    .textFieldStyle(.roundedBorder)
                
                Button("Send") {
                    Task { await sendRequest() }
                }
                .buttonStyle(.borderedProminent)
                .disabled(isLoading)
            }
            
            if isLoading {
                ProgressView()
            } else if !response.isEmpty {
                ScrollView {
                    Text(response)
                        .font(.system(.body, design: .monospaced))
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(8)
                }
            }
        }
        .padding()
    }
    
    private func sendRequest() async {
        isLoading = true
        defer { isLoading = false }
        
        guard let url = URL(string: endpoint) else {
            response = "Invalid URL"
            return
        }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            response = String(data: data, encoding: .utf8) ?? "Invalid response"
        } catch {
            response = "Error: \(error.localizedDescription)"
        }
    }
}
