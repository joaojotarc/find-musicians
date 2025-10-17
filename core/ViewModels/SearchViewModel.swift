import Foundation
import SwiftUI

// MARK: - Search ViewModel
class SearchViewModel: ObservableObject {
    @Published var musicians: [Musician] = []
    @Published var filteredMusicians: [Musician] = []
    @Published var searchText: String = ""
    @Published var selectedGenres: Set<MusicGenre> = []
    @Published var selectedEventTypes: Set<EventType> = []
    @Published var selectedPriceRange: PriceRange?
    @Published var selectedInstruments: Set<String> = []
    @Published var isLoading: Bool = false
    
    // Filtros populares para sugestões
    let popularInstruments = ["Guitarra", "Violão", "Piano", "Bateria", "Baixo", "Saxofone", "Trompete", "Voz"]
    
    init() {
        loadSampleData()
        applyFilters()
    }
    
    // MARK: - Public Methods
    func applyFilters() {
        var result = musicians
        
        // Filtro por texto
        if !searchText.isEmpty {
            result = result.filter { musician in
                musician.name.localizedCaseInsensitiveContains(searchText) ||
                musician.bio.localizedCaseInsensitiveContains(searchText) ||
                musician.instruments.contains { $0.localizedCaseInsensitiveContains(searchText) }
            }
        }
        
        // Filtro por gêneros
        if !selectedGenres.isEmpty {
            result = result.filter { musician in
                !Set(musician.genres).isDisjoint(with: selectedGenres)
            }
        }
        
        // Filtro por tipos de evento
        if !selectedEventTypes.isEmpty {
            result = result.filter { musician in
                !Set(musician.eventTypes).isDisjoint(with: selectedEventTypes)
            }
        }
        
        // Filtro por faixa de preço
        if let priceRange = selectedPriceRange {
            result = result.filter { $0.priceRange == priceRange }
        }
        
        // Filtro por instrumentos
        if !selectedInstruments.isEmpty {
            result = result.filter { musician in
                !Set(musician.instruments).isDisjoint(with: selectedInstruments)
            }
        }
        
        filteredMusicians = result.sorted { $0.rating > $1.rating }
    }
    
    func clearFilters() {
        searchText = ""
        selectedGenres.removeAll()
        selectedEventTypes.removeAll()
        selectedPriceRange = nil
        selectedInstruments.removeAll()
        applyFilters()
    }
    
    func toggleGenre(_ genre: MusicGenre) {
        if selectedGenres.contains(genre) {
            selectedGenres.remove(genre)
        } else {
            selectedGenres.insert(genre)
        }
        applyFilters()
    }
    
    func toggleEventType(_ eventType: EventType) {
        if selectedEventTypes.contains(eventType) {
            selectedEventTypes.remove(eventType)
        } else {
            selectedEventTypes.insert(eventType)
        }
        applyFilters()
    }
    
    func toggleInstrument(_ instrument: String) {
        if selectedInstruments.contains(instrument) {
            selectedInstruments.remove(instrument)
        } else {
            selectedInstruments.insert(instrument)
        }
        applyFilters()
    }
    
    // MARK: - Private Methods
    private func loadSampleData() {
        // Dados de exemplo - substituir por Firebase no futuro
        musicians = [
            Musician(
                name: "Ana Costa",
                bio: "Pianista clássica com 15 anos de experiência em casamentos e eventos corporativos.",
                instruments: ["Piano", "Teclado"],
                genres: [.classical, .jazz, .mpb],
                eventTypes: [.wedding, .corporate, .church],
                location: "Rio de Janeiro, RJ",
                profileImageURL: nil,
                rating: 4.9,
                reviewCount: 203,
                priceRange: .premium,
                availability: [],
                contactInfo: ContactInfo(email: "ana@example.com", phone: "+55 21 99999-9999"),
                portfolio: [],
                isVerified: true
            ),
            Musician(
                name: "Carlos Drum",
                bio: "Baterista profissional especializado em rock e pop.",
                instruments: ["Bateria", "Percussão"],
                genres: [.rock, .pop, .blues],
                eventTypes: [.bar, .festival, .private],
                location: "São Paulo, SP",
                profileImageURL: nil,
                rating: 4.7,
                reviewCount: 89,
                priceRange: .medium,
                availability: [],
                contactInfo: ContactInfo(email: "carlos@example.com", phone: "+55 11 99999-9998"),
                portfolio: [],
                isVerified: true
            ),
            Musician(
                name: "Marina Voz",
                bio: "Cantora versátil, especializada em MPB e Bossa Nova.",
                instruments: ["Voz", "Violão"],
                genres: [.mpb, .bossanova, .samba],
                eventTypes: [.restaurant, .bar, .wedding],
                location: "Belo Horizonte, MG",
                profileImageURL: nil,
                rating: 4.8,
                reviewCount: 156,
                priceRange: .medium,
                availability: [],
                contactInfo: ContactInfo(email: "marina@example.com", phone: "+55 31 99999-9997"),
                portfolio: [],
                isVerified: true
            )
        ]
    }
}
