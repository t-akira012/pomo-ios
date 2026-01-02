import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            List {
                Section("設定") {
                    Text("設定項目は今後追加されます")
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Pomo")
        }
    }
}

#Preview {
    ContentView()
}
