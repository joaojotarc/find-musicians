import SwiftUI

// MARK: - Search View
struct SearchView: View {
    @EnvironmentObject var viewModel: SearchViewModel
    @State private var showingFilters = false
    
    var body: some View {
        NavigationStack {
            VStack {
                // Search Bar
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                    
                    TextField("Buscar músicos...", text: $viewModel.searchText)
                        .onChange(of: viewModel.searchText) { _, _ in
                            viewModel.applyFilters()
                        }
                    
                    if !viewModel.searchText.isEmpty {
                        Button("Limpar") {
                            viewModel.searchText = ""
                            viewModel.applyFilters()
                        }
                        .foregroundColor(.blue)
                        .font(.caption)
                    }
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)
                .padding(.horizontal)
                
                // Filter Button
                HStack {
                    Button(action: { showingFilters.toggle() }) {
                        HStack {
                            Image(systemName: "slider.horizontal.3")
                            Text("Filtros")
                        }
                        .foregroundColor(.blue)
                    }
                    
                    Spacer()
                    
                    Text("\(viewModel.filteredMusicians.count) músicos")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                .padding(.horizontal)
                
                // Musicians List
                if viewModel.isLoading {
                    LoadingView()
                } else if viewModel.filteredMusicians.isEmpty {
                    EmptySearchView()
                } else {
                    List(viewModel.filteredMusicians) { musician in
                        NavigationLink(destination: MusicianDetailView(musician: musician)) {
                            MusicianCardView(musician: musician)
                        }
                        .listRowSeparator(.hidden)
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Buscar Músicos")
            .sheet(isPresented: $showingFilters) {
                FilterView()
                    .environmentObject(viewModel)
            }
        }
    }
}

// MARK: - Empty Search View
struct EmptySearchView: View {
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "music.note.list")
                .font(.system(size: 60))
                .foregroundColor(.gray)
            
            Text("Nenhum músico encontrado")
                .font(.headline)
                .foregroundColor(.gray)
            
            Text("Tente ajustar os filtros ou usar outros termos de busca")
                .font(.caption)
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
        }
        .padding()
    }
}

#Preview {
    SearchView()
        .environmentObject(SearchViewModel())
}
