import SwiftUI

/// Community activity feed
public struct CommunityFeed: View {
    @State private var activities: [Activity] = []
    
    public init() {}
    
    public var body: some View {
        List(activities) { activity in
            HStack(spacing: 12) {
                Image(systemName: activity.icon)
                    .foregroundStyle(activity.color)
                    .frame(width: 32)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(activity.title)
                        .font(.headline)
                    Text(activity.description)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Text(activity.timestamp, style: .relative)
                        .font(.caption)
                        .foregroundStyle(.tertiary)
                }
            }
            .padding(.vertical, 4)
        }
        .task {
            loadActivities()
        }
    }
    
    private func loadActivities() {
        activities = [
            Activity(
                title: "New Tutorial Published",
                description: "SwiftUI Animations Masterclass",
                icon: "book.fill",
                color: .blue,
                timestamp: Date().addingTimeInterval(-3600)
            ),
            Activity(
                title: "Community Meetup",
                description: "Detroit Swift Developers - Nov 15",
                icon: "person.3.fill",
                color: .green,
                timestamp: Date().addingTimeInterval(-7200)
            ),
            Activity(
                title: "New Package Released",
                description: "Swift Security Toolkit v1.0",
                icon: "shippingbox.fill",
                color: .orange,
                timestamp: Date().addingTimeInterval(-10800)
            ),
        ]
    }
    
    struct Activity: Identifiable {
        let id = UUID()
        let title: String
        let description: String
        let icon: String
        let color: Color
        let timestamp: Date
    }
}
