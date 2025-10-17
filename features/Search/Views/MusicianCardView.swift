import SwiftUI

// MARK: - Musician Card View
struct MusicianCardView: View {
    let musician: Musician
    
    var body: some View {
        HStack(spacing: 16) {
            // Profile Image
            AsyncImage(url: URL(string: musician.profileImageURL ?? "")) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            } placeholder: {
                Image(systemName: "person.circle.fill")
                    .font(.system(size: 40))
                    .foregroundColor(.gray)
            }
            .frame(width: 60, height: 60)
            .clipShape(Circle())
            
            // Musician Info
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(musician.name)
                        .font(.headline)
                        .fontWeight(.semibold)
                    
                    if musician.isVerified {
                        Image(systemName: "checkmark.seal.fill")
                            .foregroundColor(.blue)
                            .font(.caption)
                    }
                    
                    Spacer()
                    
                    // Rating
                    HStack(spacing: 2) {
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                            .font(.caption)
                        Text(String(format: "%.1f", musician.rating))
                            .font(.caption)
                            .fontWeight(.medium)
                        Text("(\(musician.reviewCount))")
                            .font(.caption2)
                            .foregroundColor(.gray)
                    }
                }
                
                Text(musician.location)
                    .font(.caption)
                    .foregroundColor(.gray)
                
                // Instruments
                HStack {
                    ForEach(musician.instruments.prefix(3), id: \.self) { instrument in
                        Text(instrument)
                            .font(.caption)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 2)
                            .background(Color.blue.opacity(0.1))
                            .foregroundColor(.blue)
                            .cornerRadius(4)
                    }
                    
                    if musician.instruments.count > 3 {
                        Text("+\(musician.instruments.count - 3)")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                }
                
                // Genres
                HStack {
                    ForEach(musician.genres.prefix(2), id: \.self) { genre in
                        Text(genre.rawValue)
                            .font(.caption2)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 1)
                            .background(genre.color.opacity(0.2))
                            .foregroundColor(genre.color)
                            .cornerRadius(3)
                    }
                    
                    Spacer()
                    
                    Text(musician.priceRange.description)
                        .font(.caption)
                        .fontWeight(.medium)
                        .foregroundColor(.green)
                }
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
        .padding(.horizontal, 4)
    }
}

#Preview {
    MusicianCardView(musician: Musician.sampleMusician)
        .previewLayout(.sizeThatFits)
}
