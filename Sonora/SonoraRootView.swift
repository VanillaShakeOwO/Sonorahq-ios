import SwiftUI

struct SonoraRootView: View {
    @EnvironmentObject private var player: PlayerModel
    @State private var showNowPlaying = false

    var body: some View {
        ZStack(alignment: .bottom) {
            SonoraPalette.background.ignoresSafeArea()
            VStack(spacing: 0) {
                topBar
                Group {
                    switch player.selectedTab {
                    case .home: HomeScreen()
                    case .search: SearchScreen()
                    case .library: LibraryScreen()
                    case .local: EmptyStateScreen(title: "Local Music", subtitle: "Music stored on this device will live here.", symbol: "folder")
                    case .history: EmptyStateScreen(title: "Recents", subtitle: "Your listening history will appear here.", symbol: "clock.arrow.circlepath")
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                MiniPlayer { showNowPlaying = true }
                bottomNavigation
            }
        }
        .sheet(isPresented: $showNowPlaying) { NowPlayingScreen().environmentObject(player) }
        .sheet(isPresented: $player.showQueue) { QueueSheet().environmentObject(player) }
        .sheet(isPresented: $player.showLyrics) { LyricsSheet().presentationDetents([.medium, .large]) }
    }

    private var topBar: some View {
        HStack(spacing: 10) {
            ZStack {
                RoundedRectangle(cornerRadius: 10).fill(SonoraPalette.accent)
                Image(systemName: "waveform").font(.system(size: 17, weight: .bold)).foregroundStyle(.black)
            }
            .frame(width: 34, height: 34)
            Text("sonora").font(.system(size: 22, weight: .bold, design: .rounded)).tracking(-0.7)
            Spacer()
            Button { player.showQueue = true } label: {
                Image(systemName: "text.line.first.and.arrowtriangle.forward")
                    .font(.system(size: 17, weight: .medium))
                    .foregroundStyle(SonoraPalette.secondaryText)
                    .frame(width: 38, height: 38)
                    .background(SonoraPalette.surface, in: Circle())
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 8)
        .padding(.bottom, 12)
    }

    private var bottomNavigation: some View {
        HStack(spacing: 0) {
            ForEach([SonoraTab.home, .search, .library, .local, .history]) { tab in
                Button { withAnimation(.easeInOut(duration: 0.18)) { player.selectedTab = tab } } label: {
                    VStack(spacing: 5) {
                        Image(systemName: tab.symbol).font(.system(size: 18, weight: player.selectedTab == tab ? .semibold : .regular))
                        Text(tab == .library ? "Library" : tab.rawValue)
                            .font(.system(size: 10, weight: player.selectedTab == tab ? .semibold : .medium))
                            .lineLimit(1)
                    }
                    .foregroundStyle(player.selectedTab == tab ? SonoraPalette.accent : SonoraPalette.mutedText)
                    .frame(maxWidth: .infinity)
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, 8)
        .padding(.top, 11)
        .padding(.bottom, 7)
        .background(.ultraThinMaterial)
        .overlay(alignment: .top) { Rectangle().fill(.white.opacity(0.07)).frame(height: 0.5) }
    }
}

enum SonoraPalette {
    static let background = Color(red: 0.055, green: 0.058, blue: 0.065)
    static let surface = Color(red: 0.105, green: 0.11, blue: 0.12)
    static let elevated = Color(red: 0.145, green: 0.15, blue: 0.16)
    static let accent = Color(red: 0.78, green: 0.91, blue: 0.48)
    static let primaryText = Color.white.opacity(0.94)
    static let secondaryText = Color.white.opacity(0.66)
    static let mutedText = Color.white.opacity(0.40)
}

struct SectionHeading: View {
    let title: String
    var trailing: String? = nil
    var body: some View {
        HStack {
            Text(title).font(.system(size: 20, weight: .bold, design: .rounded)).tracking(-0.4)
            Spacer()
            if let trailing { Text(trailing).font(.system(size: 12, weight: .semibold)).foregroundStyle(SonoraPalette.secondaryText) }
        }
        .foregroundStyle(SonoraPalette.primaryText)
    }
}
