import SwiftUI

struct ContentView: View {

    @State private var showChat = false
    @State private var showSignUp = false
    @State private var showHome = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Button("Open AI Chat") {
                    showChat = true
                }
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(10)

                Button("Sign Up") {
                    showSignUp = true
                }
                .padding()
                .background(Color.green)
                .foregroundColor(.white)
                .cornerRadius(10)

                Button("Home") {
                    showHome = true
                }
                .padding()
                .background(Color.orange)
                .foregroundColor(.white)
                .cornerRadius(10)
            }
            .navigationTitle("Testing Hub")
            .navigationDestination(isPresented: $showChat) {
                Text("Chat Screen")
            }
            .navigationDestination(isPresented: $showSignUp) {
                SignUpView()
            }
            .navigationDestination(isPresented: $showHome) {
                HomeView()
            }
        }
    }
}