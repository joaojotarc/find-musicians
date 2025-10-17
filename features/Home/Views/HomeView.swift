import SwiftUI

// MARK: - Home View
struct HomeView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    
                    // Header
                    HStack {
                        VStack(alignment: .leading) {
                            Text("Olá! 👋")
                                .font(.title2)
                                .fontWeight(.bold)
                            Text("Encontre o músico perfeito")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }
                        
                        Spacer()
                        
                        Button(action: {}) {
                            Image(systemName: "bell")
                                .font(.title2)
                                .foregroundColor(.gray)
                        }
                    }
                    .padding(.horizontal)
                    
                    // Quick Actions
                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ], spacing: 16) {
                        QuickActionCard(
                            title: "Buscar Músicos",
                            subtitle: "Encontre o profissional ideal",
                            icon: "magnifyingglass",
                            color: .blue
                        )
                        
                        QuickActionCard(
                            title: "Minhas Reservas",
                            subtitle: "Veja seus eventos",
                            icon: "calendar",
                            color: .green
                        )
                        
                        QuickActionCard(
                            title: "Favoritos",
                            subtitle: "Seus músicos salvos",
                            icon: "heart",
                            color: .red
                        )
                        
                        QuickActionCard(
                            title: "Histórico",
                            subtitle: "Eventos anteriores",
                            icon: "clock",
                            color: .orange
                        )
                    }
                    .padding(.horizontal)
                    
                    // Featured Section
                    VStack(alignment: .leading, spacing: 16) {
                        HStack {
                            Text("Músicos em Destaque")
                                .font(.title3)
                                .fontWeight(.bold)
                            
                            Spacer()
                            
                            Button("Ver todos") {}
                                .font(.caption)
                                .foregroundColor(.blue)
                        }
                        .padding(.horizontal)
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 16) {
                                ForEach(0..<5) { _ in
                                    FeaturedMusicianCard()
                                }
                            }
                            .padding(.horizontal)
                        }
                    }
                    
                    Spacer(minLength: 100)
                }
            }
            .navigationBarHidden(true)
        }
    }
}

// MARK: - Quick Action Card
struct QuickActionCard: View {
    let title: String
    let subtitle: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundColor(color)
                
                Spacer()
            }
            
            Text(title)
                .font(.headline)
                .fontWeight(.semibold)
            
            Text(subtitle)
                .font(.caption)
                .foregroundColor(.gray)
        }
        .padding()
        .frame(height: 100)
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

// MARK: - Featured Musician Card
struct FeaturedMusicianCard: View {
    var body: some View {
        VStack(spacing: 8) {
            Circle()
                .fill(Color.gray.opacity(0.3))
                .frame(width: 60, height: 60)
                .overlay(
                    Image(systemName: "person.fill")
                        .foregroundColor(.white)
                        .font(.title2)
                )
            
            Text("Nome do Músico")
                .font(.caption)
                .fontWeight(.medium)
            
            Text("Instrumentos")
                .font(.caption2)
                .foregroundColor(.gray)
            
            HStack(spacing: 2) {
                Image(systemName: "star.fill")
                    .foregroundColor(.yellow)
                    .font(.caption2)
                Text("4.8")
                    .font(.caption2)
                    .fontWeight(.medium)
            }
        }
        .frame(width: 100)
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.1), radius: 3, x: 0, y: 1)
    }
}

#Preview {
    HomeView()
}
