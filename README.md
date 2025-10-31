# SwiftUI DevRel Kit

Beautiful, reusable SwiftUI components for developer relations, documentation, and community engagement.

## 🎨 Components

### CodeBlock
Syntax-highlighted code with copy functionality
```swift
CodeBlock("""
let greeting = "Hello, Detroit!"
print(greeting)
""", language: "swift")
```

### APIExplorer
Interactive API testing interface
```swift
APIExplorer()
```

### TutorialCard
Learning content cards with difficulty badges
```swift
TutorialCard(
    title: "SwiftUI Basics",
    description: "Learn the fundamentals",
    difficulty: .beginner,
    duration: "30 min"
) {
    // Navigate to tutorial
}
```

### LivePreview
Live code preview with toggle
```swift
LivePreview {
    Text("Hello, World!")
        .font(.largeTitle)
}
```

### CommunityFeed
Activity feed for community engagement
```swift
CommunityFeed()
```

## 📦 Installation

```swift
dependencies: [
    .package(url: "https://github.com/durellwilson/swiftui-devrel-kit.git", from: "1.0.0")
]
```

## 🚀 Quick Start

```swift
import SwiftUI
import SwiftUIDevRelKit

struct ContentView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                TutorialCard(
                    title: "Getting Started",
                    description: "Your first SwiftUI app",
                    difficulty: .beginner,
                    duration: "15 min"
                ) {
                    print("Start tutorial")
                }
                
                CodeBlock("""
                struct HelloWorld: View {
                    var body: some View {
                        Text("Hello, Detroit!")
                    }
                }
                """)
                
                CommunityFeed()
            }
            .padding()
        }
    }
}
```

## 🎯 Use Cases

### Documentation Sites
- Interactive code examples
- API explorers
- Live previews

### Learning Platforms
- Tutorial cards
- Progress tracking
- Code playgrounds

### Community Apps
- Activity feeds
- Event listings
- Member profiles

## 🏗️ Architecture

- **SwiftUI native**: No UIKit dependencies
- **Composable**: Mix and match components
- **Customizable**: Modify colors, fonts, layouts
- **Accessible**: VoiceOver support

## 🌟 Detroit DevRel

Built for Detroit's developer community to create engaging educational content.

**Perfect for**:
- Meetup presentations
- Workshop materials
- Online courses
- Community apps

## 📝 License

MIT License

---

**Built with ❤️ in Detroit** 🏭
