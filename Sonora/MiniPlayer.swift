import SwiftUI

struct MiniPlayer: View {
    @EnvironmentObject private var player: PlayerModel
    let open: () -> Void

    var body: some View {
        HStack(spacing: 11) {
            Button(action: open) { ArtworkView(size: 43) }
                .buttonStyle(.plain)
            Button(action: open) {
                VStack(alignment: .leading, spacing: 3) {
                    Text(player.currentTrack.title).font(.system(size: 12, weight: .semibold)).foregroundStyle(SonoraPalette.primaryText).lineLimit(1)
                    Text(player.currentTrack.artist).font(.system(size: 10)).foregroundStyle(SonoraPalette.secondaryText)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }.buttonStyle(.plain)
            Button { player.togglePlayback() } label: {
                Image(systemName: player.isPlaying ? "pause.fill" : "play.fill")
                    .font(.system(size: 18, weight: .semibold)).foregroundStyle(SonoraPalette.primaryText)
                    .frame(width: 38, height: 42)
            }
            Button { player.play(SonoraAlbum.featured.tracks[2]) } label: {
                Image(systemName: "forward.end.fill").font(.system(size: 16)).foregroundStyle(SonoraPalette.secondaryText)
            }.frame(width: 28, height: 42)
        }
        .padding(.horizontal, 12).padding(.vertical, 8)
        .background(SonoraPalette.elevated, in: RoundedRectangle(cornerRadius: 14))
        .overlay(alignment: .bottomLeading) {
            GeometryReader { proxy in
                Capsule().fill(SonoraPalette.accent).frame(width: proxy.size.width * player.progress, height: 2)
            }.frame(height: 2).padding(.horizontal, 8)
        }
        .padding(.horizontal, 12).padding(.bottom, 8)
    }
}
