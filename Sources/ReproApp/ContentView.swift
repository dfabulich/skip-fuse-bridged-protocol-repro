import SwiftUI
import ReproLib

struct ContentView: View {
    @State var result = "Not run"

    var body: some View {
        VStack(spacing: 20) {
            Text(result)
            Button("Overriding greet") {
                result = overridingGreeting()
            }
            Button("Inherited greet") {
                result = inheritingGreeting()
            }
        }
    }
}
