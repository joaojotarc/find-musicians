import SwiftUI

// MARK: - Filter View
struct FilterView: View {
    @EnvironmentObject var viewModel: SearchViewModel
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    
                    // Gêneros Musicais
                    FilterSectionView(title: "Gêneros Musicais") {
                        LazyVGrid(columns: [
                            GridItem(.flexible()),
                            GridItem(.flexible())
                        ], spacing: 8) {
                            ForEach(MusicGenre.allCases, id: \.self) { genre in
                                FilterChip(
                                    title: genre.rawValue,
                                    isSelected: viewModel.selectedGenres.contains(genre),
                                    color: genre.color
                                ) {
                                    viewModel.toggleGenre(genre)
                                }
                            }
                        }
                    }
                    
                    // Instrumentos
                    FilterSectionView(title: "Instrumentos") {
                        LazyVGrid(columns: [
                            GridItem(.flexible()),
                            GridItem(.flexible())
                        ], spacing: 8) {
                            ForEach(viewModel.popularInstruments, id: \.self) { instrument in
                                FilterChip(
                                    title: instrument,
                                    isSelected: viewModel.selectedInstruments.contains(instrument),
                                    color: .blue
                                ) {
                                    viewModel.toggleInstrument(instrument)
                                }
                            }
                        }
                    }
                    
                    // Tipos de Evento
                    FilterSectionView(title: "Tipos de Evento") {
                        LazyVGrid(columns: [
                            GridItem(.flexible()),
                            GridItem(.flexible())
                        ], spacing: 8) {
                            ForEach(EventType.allCases, id: \.self) { eventType in
                                FilterChip(
                                    title: eventType.rawValue,
                                    isSelected: viewModel.selectedEventTypes.contains(eventType),
                                    color: .purple
                                ) {
                                    viewModel.toggleEventType(eventType)
                                }
                            }
                        }
                    }
                    
                    // Faixa de Preço
                    FilterSectionView(title: "Faixa de Preço") {
                        VStack(spacing: 8) {
                            ForEach(PriceRange.allCases, id: \.self) { priceRange in
                                Button(action: {
                                    if viewModel.selectedPriceRange == priceRange {
                                        viewModel.selectedPriceRange = nil
                                    } else {
                                        viewModel.selectedPriceRange = priceRange
                                    }
                                    viewModel.applyFilters()
                                }) {
                                    HStack {
                                        Text("\(priceRange.rawValue) \(priceRange.description)")
                                            .foregroundColor(viewModel.selectedPriceRange == priceRange ? .white : .primary)
                                        Spacer()
                                        if viewModel.selectedPriceRange == priceRange {
                                            Image(systemName: "checkmark")
                                                .foregroundColor(.white)
                                        }
                                    }
                                    .padding()
                                    .background(
                                        viewModel.selectedPriceRange == priceRange ?
                                        Color.green : Color(.systemGray6)
                                    )
                                    .cornerRadius(8)
                                }
                            }
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Filtros")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Limpar") {
                        viewModel.clearFilters()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Aplicar") {
                        dismiss()
                    }
                    .fontWeight(.semibold)
                }
            }
        }
    }
}

// MARK: - Filter Section View
struct FilterSectionView<Content: View>: View {
    let title: String
    let content: Content
    
    init(title: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.headline)
                .fontWeight(.semibold)
            
            content
        }
    }
}

// MARK: - Filter Chip
struct FilterChip: View {
    let title: String
    let isSelected: Bool
    let color: Color
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.caption)
                .fontWeight(.medium)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(isSelected ? color : Color(.systemGray6))
                .foregroundColor(isSelected ? .white : .primary)
                .cornerRadius(16)
        }
    }
}

#Preview {
    FilterView()
        .environmentObject(SearchViewModel())
}
