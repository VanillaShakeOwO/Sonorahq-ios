import SwiftUI

struct NowPlayingScreen: View {
    @EnvironmentObject private var player: PlayerModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            LinearGradient(colors: [SonoraAlbum.featured.colors[0].opacity(0.55), SonoraPalette.background, SonoraPalette.background], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            VStack(spacing: 0) {
                HStack {
                    Button { dismiss() } label: { Image(systemName: "chevron.down").font(.system(size: 17, weight: .semibold)).foregroundStyle(SonoraPalette.primaryText) }
                    Spacer()
                    VStack(spacing: 2) {
                        Text("PLAYING FROM ALBUM").font(.system(size: 9, weight: .bold)).tracking(1.5)
                        Text("From Zero").font(.system(size: 12, weight: .semibold))
                    }.foregroundStyle(SonoraPalette.primaryText)
                    Spacer()
                    Button { player.showQueue = true } label: { Image(systemName: "text.line.first.and.arrowtriangle.forward").foregroundStyle(SonoraPalette.primaryText) }
                }
                .padding(.horizontal, 22).padding(.top, 12)
                Spacer(minLength: 18)
                GeometryReader { proxy in
                    ArtworkView(size: min(proxy.size.width, proxy.size.height, 340))
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
                .frame(height: 340)
                Spacer(minLength: 25)
                HStack(alignment: .center) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text(player.currentTrack.title).font(.system(size: 22, weight: .bold, design: .rounded)).tracking(-0.4).foregroundStyle(SonoraPalette.primaryText).lineLimit(1)
                        Text(player.currentTrack.artist).font(.system(size: 14, weight: .medium)).foregroundStyle(SonoraPalette.secondaryText)
                    }
                    Spacer()
                    Image(systemName: "heart").font(.system(size: 21)).foregroundStyle(SonoraPalette.secondaryText)
                }.padding(.horizontal, 26)
                VStack(spacing: 8) {
                    Slider(value: $player.progress).tint(SonoraPalette.accent)
                    HStack {
                        Text("1:04")
                        Spacer()
                        Text("3:10")
                    }.font(.system(size: 10, weight: .medium, design: .monospaced)).foregroundStyle(SonoraPalette.mutedText)
                }.padding(.horizontal, 24).padding(.top, 22)
                HStack(spacing: 36) {
                    Image(systemName: "shuffle").font(.system(size: 17))
                    Image(systemName: "backward.end.fill").font(.system(size: 24))
                    Button { player.togglePlayback() } label: {
                        Image(systemName: player.isPlaying ? "pause.fill" : "play.fill")
                            .font(.system(size: 25, weight: .bold)).foregroundStyle(.black)
                            .frame(width: 66, height: 66).background(SonoraPalette.accent, in: Circle())
                    }
                    Image(systemName: "forward.end.fill").font(.system(size: 24))
                    Image(systemName: "repeat").font(.system(size: 17))
                }.foregroundStyle(SonoraPalette.primaryText).padding(.top, 25)
                HStack {
                    Button { player.showLyrics = true } label: { Label("Lyrics", systemImage: "quote.bubble") }
                    Spacer()
                    Button { player.showQueue = true } label: { Label("Queue", systemImage: "list.bullet") }
                }
                .font(.system(size: 12, weight: .semibold)).foregroundStyle(SonoraPalette.secondaryText)
                .padding(.horizontal, 26).padding(.top, 28).padding(.bottom, 24)
            }
        }
        .preferredColorScheme(.dark)
    }
}

struct QueueSheet: View {
    @EnvironmentObject private var player: PlayerModel
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        NavigationStack {
            List {
                Section("Now playing") {
                    trackRow(player.currentTrack, active: true)
                }
                Section("Up next") {
                    ForEach(SonoraAlbum.featured.tracks) { track in
                        Button { player.play(track); dismiss() } label: { trackRow(track, active: false) }
                            .listRowBackground(SonoraPalette.background)
                    }
                }
            }
            .scrollContentBackground(.hidden)
            .background(SonoraPalette.background)
            .navigationTitle("Queue")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarColorScheme(.dark, for: .navigationBar)
        }
        .preferredColorScheme(.dark)
    }
    private func trackRow(_ track: SonoraTrack, active: Bool) -> some View {
        HStack(spacing: 12) {
            ArtworkView(size: 38)
            VStack(alignment: .leading, spacing: 3) {
                Text(track.title).font(.system(size: 13, weight: .semibold)).foregroundStyle(active ? SonoraPalette.accent : SonoraPalette.primaryText)
                Text(track.artist).font(.system(size: 11)).foregroundStyle(SonoraPalette.secondaryText)
            }
            Spacer()
            Text(track.duration).font(.system(size: 10, design: .monospaced)).foregroundStyle(SonoraPalette.mutedText)
        }
        .listRowBackground(SonoraPalette.background)
    }
}

struct LyricsSheet: View {
    var body: some View {
        VStack(spacing: 18) {
            Capsule().fill(.white.opacity(0.2)).frame(width: 38, height: 4).padding(.top, 12)
            Text("LYRICS").font(.system(size: 10, weight: .bold)).tracking(2).foregroundStyle(SonoraPalette.accent)
            Text("Lyrics will appear here when a supported lyrics source is connected.")
                .font(.system(size: 20, weight: .semibold, design: .rounded))
                .foregroundStyle(SonoraPalette.primaryText).multilineTextAlignment(.center)
                .padding(24)
            Spacer()
        }
        .frame(maxWidth: .infinity)
        .background(SonoraPalette.background.ignoresSafeArea())
        .preferredColorScheme(.dark)
    }
}
