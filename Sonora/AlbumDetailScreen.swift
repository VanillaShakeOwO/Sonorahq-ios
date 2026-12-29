import SwiftUI

struct AlbumDetailScreen: View {
    @EnvironmentObject private var player: PlayerModel
    @Environment(\.dismiss) private var dismiss
    private let album = SonoraAlbum.featured

    var body: some View {
        ZStack {
            LinearGradient(colors: [album.colors[0].opacity(0.48), SonoraPalette.background, SonoraPalette.background], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 20) {
                    HStack {
                        Button { dismiss() } label: {
                            Image(systemName: "chevron.down").font(.system(size: 15, weight: .semibold))
                                .foregroundStyle(SonoraPalette.primaryText)
                                .frame(width: 36, height: 36).background(.black.opacity(0.24), in: Circle())
                        }
                        Spacer()
                        Image(systemName: "ellipsis").foregroundStyle(SonoraPalette.primaryText)
                            .frame(width: 36, height: 36).background(.black.opacity(0.24), in: Circle())
                    }
                    .padding(.top, 12)
                    HStack {
                        Spacer()
                        ArtworkView(size: 228, colors: album.colors)
                            .shadow(color: .black.opacity(0.4), radius: 22, y: 12)
                        Spacer()
                    }
                    VStack(alignment: .leading, spacing: 8) {
                        Text("ALBUM").font(.system(size: 10, weight: .bold)).tracking(2).foregroundStyle(SonoraPalette.accent)
                        Text(album.title).font(.system(size: 31, weight: .bold, design: .rounded)).tracking(-0.8).foregroundStyle(SonoraPalette.primaryText)
                        Text(album.artist).font(.system(size: 15, weight: .semibold)).foregroundStyle(SonoraPalette.primaryText)
                        Text("2024  ·  \(album.tracks.count) tracks  ·  33 min").font(.system(size: 12)).foregroundStyle(SonoraPalette.secondaryText)
                    }
                    HStack(spacing: 18) {
                        Button {
                            if let first = album.tracks.first { player.play(first) }
                        } label: {
                            Image(systemName: "play.fill").font(.system(size: 17, weight: .bold))
                                .foregroundStyle(.black).frame(width: 54, height: 54)
                                .background(SonoraPalette.accent, in: Circle())
                        }
                        Image(systemName: "shuffle").font(.system(size: 21)).foregroundStyle(SonoraPalette.secondaryText)
                        Image(systemName: "heart").font(.system(size: 21)).foregroundStyle(SonoraPalette.secondaryText)
                        Spacer()
                        Image(systemName: "arrow.down.circle").font(.system(size: 21)).foregroundStyle(SonoraPalette.secondaryText)
                        Image(systemName: "ellipsis").font(.system(size: 21)).foregroundStyle(SonoraPalette.secondaryText)
                    }
                    VStack(spacing: 0) {
                        ForEach(Array(album.tracks.enumerated()), id: \.element.id) { index, track in
                            Button { player.play(track) } label: {
                                HStack(spacing: 13) {
                                    Text("\(index + 1)").font(.system(size: 12, design: .monospaced)).foregroundStyle(SonoraPalette.mutedText).frame(width: 18)
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(track.title).font(.system(size: 14, weight: .semibold)).foregroundStyle(track.title == player.currentTrack.title ? SonoraPalette.accent : SonoraPalette.primaryText)
                                        Text(track.artist).font(.system(size: 11)).foregroundStyle(SonoraPalette.secondaryText)
                                    }
                                    Spacer()
                                    Text(track.duration).font(.system(size: 10, design: .monospaced)).foregroundStyle(SonoraPalette.mutedText)
                                    Image(systemName: "ellipsis").font(.system(size: 14)).foregroundStyle(SonoraPalette.mutedText)
                                }
                                .padding(.vertical, 12)
                                .contentShape(Rectangle())
                            }
                            .buttonStyle(.plain)
                            if index != album.tracks.count - 1 {
                                Divider().overlay(.white.opacity(0.06)).padding(.leading, 31)
                            }
                        }
                    }
                    .padding(.top, 2)
                }
                .padding(.horizontal, 22)
                .padding(.bottom, 35)
            }
        }
        .preferredColorScheme(.dark)
    }
}
