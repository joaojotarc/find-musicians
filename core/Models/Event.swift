import Foundation
import SwiftUI

// MARK: - Event Model
struct Event: Identifiable, Codable {
    let id = UUID()
    var title: String
    var description: String
    var date: Date
    var location: String
    var eventType: EventType
    var budget: PriceRange
    var duration: TimeInterval // em segundos
    var requiredInstruments: [String]
    var preferredGenres: [MusicGenre]
    var clientID: String
    var musicianID: String?
    var status: BookingStatus
    
    static let sampleEvent = Event(
        title: "Casamento Maria & João",
        description: "Cerimônia e festa de casamento com 150 convidados",
        date: Date().addingTimeInterval(7 * 24 * 60 * 60), // 1 semana a partir de hoje
        location: "Salão de Festas Villa Verde, São Paulo",
        eventType: .wedding,
        budget: .medium,
        duration: 4 * 60 * 60, // 4 horas
        requiredInstruments: ["Violão", "Voz"],
        preferredGenres: [.mpb, .bossanova],
        clientID: "client123",
        musicianID: nil,
        status: .pending
    )
}

enum BookingStatus: String, CaseIterable, Codable {
    case pending = "Pendente"
    case confirmed = "Confirmado"
    case completed = "Concluído"
    case cancelled = "Cancelado"
    
    var color: Color {
        switch self {
        case .pending: return .orange
        case .confirmed: return .green
        case .completed: return .blue
        case .cancelled: return .red
        }
    }
}
