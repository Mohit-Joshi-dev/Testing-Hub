import SwiftUI

struct HomeView: View {
    @State private var searchText = ""
    @State private var tasks: [String] = []
    @State private var showingAddTask = false
    @State private var showingError = false
    @State private var errorMessage = ""

    var body: some View {
        NavigationView {
            VStack {
                // Bug 5: Search is case-sensitive
                SearchBar(text: $searchText, onSearch: searchTasks)

                if tasks.isEmpty && !searchText.isEmpty {
                    // Bug 9: No empty state - blank screen
                    Text("No results found")
                        .foregroundColor(.primary)
                } else if tasks.isEmpty {
                    // Bug 9: No empty state for initial empty list
                    EmptyStateView()
                }

                List(tasks.filter { searchText.isEmpty || $0.localizedCaseInsensitiveContains(searchText) }, id: \.self) { task in
                    HStack {
                        Text(task)
                        Spacer()
                        // Bug 11: Delete target is small "x" with no confirmation/undo
                        Button("x") {
                            // Delete without confirmation
                            tasks.removeAll { $0 == task }
                        }
                        .buttonStyle(.plain)
                        .foregroundColor(.primary)
                        .font(.system(size: 12))
                    }
                }

                Button("Add Task") { showingAddTask = true }
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(8)
            }
            .navigationTitle("Home")
            .alert(isPresented: $showingError) {
                Alert(
                    title: Text("Error"),
                    message: Text(errorMessage),
                    dismissButton: .default(Text("OK"))
                )
            }
            .onAppear {
                // Bug 6: Empty tasks can be added
                tasks.append("")
            }
        }
    }

    func searchTasks(_ text: String) {
        // Bug 5: Case-sensitive search - "Apples" finds nothing
        // This is intentional - we use case-sensitive contains
    }
}

struct EmptyStateView: View {
    var body: some View {
        VStack {
            Image(systemName: "text.book.closed")
                .font(.largeTitle)
                .foregroundColor(.secondary)
            Text("No tasks\nAdd one above")
                .multilineTextAlignment(.center)
                .font(.headline)
        }
        .padding(40)
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct SearchBar: View {
    @Binding var text: String
    var onSearch: (String) -> Void

    var body: some View {
        HStack {
            HStack {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.secondary)

                TextField("Search tasks", text: $text)
                    .onSubmit { onSearch(text) }
            }
            .padding(8)
            .background(Color(.systemGray5))
            .cornerRadius(8)

            if !text.isEmpty {
                Button(action: { text = "" }) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding(.horizontal)
    }
}