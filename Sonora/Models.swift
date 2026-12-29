import SwiftUI

enum SonoraTab: String, CaseIterable, Identifiable {
    case home = "Home"
    case search = "Search"
    case library = "Your Library"
    case local = "Local Music"
    case history = "Recents"

    var id: String { rawValue }
    var symbol: String {
        switch self {
        case .home: "house"
        case .search: "magnifyingglass"
        case .library: "square.stack"
        case .local: "folder"
        case .history: "clock.arrow.circlepath"
        }
    }
}

struct SonoraTrack: Identifiable {
    let id = UUID()
    let title: String
    let artist: String
    let duration: String
    var isExplicit = false
}

struct SonoraAlbum: Identifiable {
    let id = UUID()
    let title: String
    let artist: String
    let year: String
    let tracks: [SonoraTrack]
    let colors: [Color]

    static let featured = SonoraAlbum(
        title: "From Zero",
        artist: "Linkin Park",
        year: "2024",
        tracks: [
            .init(title: "From Zero (Intro)", artist: "Linkin Park", duration: "0:22"),
            .init(title: "The Emptiness Machine", artist: "Linkin Park", duration: "3:10"),
            .init(title: "Cut the Bridge", artist: "Linkin Park", duration: "3:48"),
            .init(title: "Heavy Is the Crown", artist: "Linkin Park", duration: "2:47"),
            .init(title: "Over Each Other", artist: "Linkin Park", duration: "2:50"),
            .init(title: "Casualty", artist: "Linkin Park", duration: "2:20"),
            .init(title: "Overflow", artist: "Linkin Park", duration: "3:31"),
            .init(title: "Two Faced", artist: "Linkin Park", duration: "3:03"),
            .init(title: "Stained", artist: "Linkin Park", duration: "3:05"),
            .init(title: "IGYEIH", artist: "Linkin Park", duration: "3:29"),
            .init(title: "Good Things Go", artist: "Linkin Park", duration: "3:29")
        ],
        colors: [Color(red: 0.64, green: 0.28, blue: 0.18), Color(red: 0.16, green: 0.12, blue: 0.14)]
    )
}

final class PlayerModel: ObservableObject {
    @Published var isPlaying = false
    @Published var currentTrack = SonoraAlbum.featured.tracks[1]
    @Published var progress = 0.28
    @Published var selectedTab: SonoraTab = .home
    @Published var showQueue = false
    @Published var showLyrics = false

    func play(_ track: SonoraTrack) {
        currentTrack = track
        isPlaying = true
        progress = 0
    }

    func togglePlayback() { isPlaying.toggle() }
}
