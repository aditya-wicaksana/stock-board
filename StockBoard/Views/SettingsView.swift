import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var store: PortfolioStore
    @Environment(\.dismiss) private var dismiss
    @State private var apiKeyInput = ""

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    SecureField("Finnhub API Key", text: $apiKeyInput)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()

                    Button("Save API Key") {
                        store.saveAPIKey(apiKeyInput.trimmingCharacters(in: .whitespacesAndNewlines))
                    }
                    .disabled(apiKeyInput.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                } header: {
                    Text("API Key")
                } footer: {
                    Text("Get a free API key at finnhub.io. Your key is stored locally on this device.")
                }

                Section("About") {
                    LabeledContent("App", value: "StockBoard")
                    LabeledContent("Version", value: "1.0.0")
                    LabeledContent("Data Source", value: "Finnhub")
                    LabeledContent("Max Tickers", value: "\(Constants.maxTickers)")
                }

                Section("Market Hours (Eastern Time)") {
                    LabeledContent("Pre-Market", value: "4:00 AM – 9:30 AM")
                    LabeledContent("Regular", value: "9:30 AM – 4:00 PM")
                    LabeledContent("After-Hours", value: "4:00 PM – 8:00 PM")
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
            .onAppear {
                apiKeyInput = store.apiKey
            }
        }
    }
}
