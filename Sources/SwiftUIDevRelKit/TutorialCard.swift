import SwiftUI

/// Tutorial card for learning content
public struct TutorialCard: View {
    let title: String
    let description: String
    let difficulty: Difficulty
    let duration: String
    let action: () -> Void
    
    public init(
        title: String,
        description: String,
        difficulty: Difficulty,
        duration: String,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.description = description
        self.difficulty = difficulty
        self.duration = duration
        self.action = action
    }
    
    public var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text(title)
                        .font(.headline)
                    Spacer()
                    difficultyBadge
                }
                
                Text(description)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
                
                HStack {
                    Label(duration, systemImage: "clock")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Spacer()
                    Image(systemName: "arrow.right.circle.fill")
                        .foregroundStyle(.blue)
                }
            }
            .padding()
            .background(Color(.systemBackground))
            .cornerRadius(12)
            .shadow(radius: 2)
        }
        .buttonStyle(.plain)
    }
    
    private var difficultyBadge: some View {
        Text(difficulty.rawValue)
            .font(.caption.bold())
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(difficulty.color.opacity(0.2))
            .foregroundStyle(difficulty.color)
            .cornerRadius(4)
    }
    
    public enum Difficulty: String {
        case beginner = "Beginner"
        case intermediate = "Intermediate"
        case advanced = "Advanced"
        
        var color: Color {
            switch self {
            case .beginner: return .green
            case .intermediate: return .orange
            case .advanced: return .red
            }
        }
    }
}
