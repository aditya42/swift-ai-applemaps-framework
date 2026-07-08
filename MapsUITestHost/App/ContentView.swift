import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "map")
                .font(.system(size: 44))
                .accessibilityIdentifier("host.map.icon")
            Text("Apple Maps UI Test Host")
                .font(.headline)
                .accessibilityIdentifier("host.title")
            Text("This host app only supports the XCUITest target. Tests launch Apple Maps by bundle identifier.")
                .font(.footnote)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
                .accessibilityIdentifier("host.subtitle")
        }
        .padding()
    }
}
