import Foundation
import SwiftUI

// MARK: - Musician Model
struct Musician: Identifiable, Codable, Hashable {
    let id = UUID()
    var name: String
    var bio: String
    var instruments: [String]
    var genres: [MusicGenre]
    var eventTypes: [EventType]
    var location: String
    var profileImageURL: String?
    var rating: Double
    var reviewCount: Int
    var priceRange: PriceRange
    var availability: [Date]
    var contactInfo: ContactInfo
    var portfolio: [PortfolioItem]
    var isVerified: Bool
    
    static let sampleMusician = Musician(
        name: "João Silva",
        bio: "Guitarrista profissional com 10 anos de experiência em eventos corporativos e casamentos.",
        instruments: ["Guitarra", "Violão"],
        genres: [.rock, .pop, .mpb],
        eventTypes: [.wedding, .corporate, .birthday],
        location: "São Paulo, SP",
        profileImageURL: nil,
        rating: 4.8,
        reviewCount: 127,
        priceRange: .medium,
        availability: [],
        contactInfo: ContactInfo(email: "joao@example.com", phone: "+55 11 99999-9999"),
        portfolio: [],
        isVerified: true
    )
}

// MARK: - Supporting Models
struct ContactInfo: Codable, Hashable {
    let email: String
    let phone: String
    var instagram: String?
    var youtube: String?
}

struct PortfolioItem: Identifiable, Codable, Hashable {
    let id = UUID()
    let title: String
    let description: String
    let mediaURL: String
    let type: MediaType
}

enum MediaType: String, CaseIterable, Codable {
    case audio = "audio"
    case video = "video"
    case image = "image"
}

enum MusicGenre: String, CaseIterable, Codable {
    case rock = "Rock"
    case pop = "Pop"
    case jazz = "Jazz"
    case blues = "Blues"
    case classical = "Clássica"
    case mpb = "MPB"
    case samba = "Samba"
    case bossanova = "Bossa Nova"
    case eletronic = "Eletrônica"
    case gospel = "Gospel"
    
    var color: Color {
        switch self {
        case .rock: return .red
        case .pop: return .pink
        case .jazz: return .blue
        case .blues: return .indigo
        case .classical: return .purple
        case .mpb: return .green
        case .samba: return .orange
        case .bossanova: return .yellow
        case .eletronic: return .cyan
        case .gospel: return .mint
        }
    }
}

enum EventType: String, CaseIterable, Codable {
    case wedding = "Casamento"
    case birthday = "Aniversário"
    case corporate = "Evento Corporativo"
    case bar = "Bar/Pub"
    case restaurant = "Restaurante"
    case festival = "Festival"
    case private = "Evento Privado"
    case church = "Igreja"
    case theater = "Teatro"
    case street = "Rua"
}

enum PriceRange: String, CaseIterable, Codable {
    case budget = "$"
    case medium = "$$"
    case premium = "$$$"
    case luxury = "$$$$"
    
    var description: String {
        switch self {
        case .budget: return "Até R$ 500"
        case .medium: return "R$ 500 - R$ 1.500"
        case .premium: return "R$ 1.500 - R$ 3.000"
        case .luxury: return "Acima de R$ 3.000"
        }
    }
}
