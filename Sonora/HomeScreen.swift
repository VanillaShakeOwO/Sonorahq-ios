import SwiftUI

struct HomeScreen: View {
    @State private var showAlbum = false
    private let album = SonoraAlbum.featured
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 26) {
                VStack(alignment: .leading, spacing: 5) {
                    Text("YOUR MUSIC, YOUR WAY").font(.system(size: 10, weight: .bold)).tracking(2.2).foregroundStyle(SonoraPalette.accent)
                    Text("Good afternoon").font(.system(size: 29, weight: .bold, design: .rounded)).tracking(-0.8).foregroundStyle(SonoraPalette.primaryText)
                }
                featured
                VStack(alignment: .leading, spacing: 14) {
                    SectionHeading(title: "Jump back in", trailing: "See all")
                    HStack(spacing: 13) {
                        compactCard("From Zero", subtitle: "Linkin Park", colors: album.colors)
                        compactCard("Your favorites", subtitle: "Made for you", colors: [.purple.opacity(0.8), .blue.opacity(0.5)])
                    }
                }
                VStack(alignment: .leading, spacing: 14) {
                    SectionHeading(title: "Recently played")
                    ForEach(album.tracks.prefix(4)) { track in
                        HStack(spacing: 12) {
                            ArtworkView(size: 48)
                            VStack(alignment: .leading, spacing: 3) {
                                Text(track.title).font(.system(size: 14, weight: .semibold)).foregroundStyle(SonoraPalette.primaryText)
                                Text(track.artist).font(.system(size: 12)).foregroundStyle(SonoraPalette.secondaryText)
                            }
                            Spacer()
                            Image(systemName: "ellipsis").foregroundStyle(SonoraPalette.mutedText)
                        }
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 10)
            .padding(.bottom, 24)
        }
        .sheet(isPresented: $showAlbum) { AlbumDetailScreen().presentationDragIndicator(.visible) }
    }

    private var featured: some View {
        VStack(alignment: .leading, spacing: 13) {
            ZStack(alignment: .bottomLeading) {
                ArtworkView(size: 0, colors: album.colors).hidden()
                GeometryReader { proxy in
                    ZStack(alignment: .bottomLeading) {
                        LinearGradient(colors: album.colors, startPoint: .topLeading, endPoint: .bottomTrailing)
                        ArtworkView(size: min(proxy.size.height * 0.72, 205), colors: album.colors)
                            .rotationEffect(.degrees(7))
                            .position(x: proxy.size.width * 0.75, y: proxy.size.height * 0.47)
                        LinearGradient(colors: [.clear, .black.opacity(0.7)], startPoint: .center, endPoint: .bottom)
                        VStack(alignment: .leading, spacing: 5) {
                            Text("FEATURED ALBUM").font(.system(size: 9, weight: .bold)).tracking(1.8).foregroundStyle(.white.opacity(0.7))
                            Text(album.title).font(.system(size: 25, weight: .bold, design: .rounded)).tracking(-0.5)
                            Text(album.artist).font(.system(size: 13, weight: .medium)).foregroundStyle(.white.opacity(0.8))
                        }
                        .padding(18)
                    }
                }
            }
            .frame(height: 210)
            .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
            HStack(spacing: 10) {
                Button { showAlbum = true } label: {
                    Label("Open album", systemImage: "square.stack")
                        .font(.system(size: 13, weight: .bold))
                        .foregroundStyle(SonoraPalette.primaryText)
                        .padding(.horizontal, 14).padding(.vertical, 11)
                        .background(SonoraPalette.surface, in: Capsule())
                }
                Button { showAlbum = true } label: {
                    Label("Play", systemImage: "play.fill")
                    .font(.system(size: 13, weight: .bold))
                    .foregroundStyle(.black)
                    .padding(.horizontal, 17).padding(.vertical, 11)
                    .background(SonoraPalette.accent, in: Capsule())
                }
                .buttonStyle(.plain)
                Image(systemName: "shuffle").font(.system(size: 16, weight: .semibold)).foregroundStyle(SonoraPalette.secondaryText)
                Spacer()
                Image(systemName: "heart").foregroundStyle(SonoraPalette.secondaryText)
                Image(systemName: "ellipsis").foregroundStyle(SonoraPalette.secondaryText)
            }
        }
    }

    private func compactCard(_ title: String, subtitle: String, colors: [Color]) -> some View {
        HStack(spacing: 10) {
            ArtworkView(size: 55, colors: colors)
            VStack(alignment: .leading, spacing: 4) {
                Text(title).font(.system(size: 12, weight: .semibold)).foregroundStyle(SonoraPalette.primaryText).lineLimit(2)
                Text(subtitle).font(.system(size: 10)).foregroundStyle(SonoraPalette.secondaryText)
            }
            Spacer(minLength: 0)
        }
        .padding(9)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(SonoraPalette.surface, in: RoundedRectangle(cornerRadius: 12))
    }
}

struct SearchScreen: View {
    @State private var query = ""
    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text("Search").font(.system(size: 29, weight: .bold, design: .rounded)).foregroundStyle(SonoraPalette.primaryText)
            HStack(spacing: 10) {
                Image(systemName: "magnifyingglass").foregroundStyle(SonoraPalette.mutedText)
                TextField("Songs, albums, artists…", text: $query).tint(SonoraPalette.accent)
            }
            .padding(14).background(SonoraPalette.surface, in: RoundedRectangle(cornerRadius: 12))
            Text("Explore Sonora").font(.system(size: 16, weight: .bold)).foregroundStyle(SonoraPalette.primaryText)
            Text("Connect a music service or add local files to start discovering music.")
                .font(.system(size: 13)).foregroundStyle(SonoraPalette.secondaryText)
            Spacer()
        }
        .padding(20)
    }
}

struct LibraryScreen: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                Text("Your Library").font(.system(size: 29, weight: .bold, design: .rounded)).foregroundStyle(SonoraPalette.primaryText)
                ForEach(["Playlists", "Albums", "Artists", "Songs", "Favorites"], id: \.self) { item in
                    HStack(spacing: 14) {
                        RoundedRectangle(cornerRadius: 10).fill(SonoraPalette.elevated).frame(width: 48, height: 48)
                            .overlay(Image(systemName: icon(for: item)).foregroundStyle(SonoraPalette.accent))
                        Text(item).font(.system(size: 15, weight: .semibold)).foregroundStyle(SonoraPalette.primaryText)
                        Spacer()
                        Image(systemName: "chevron.right").font(.system(size: 12, weight: .semibold)).foregroundStyle(SonoraPalette.mutedText)
                    }
                }
            }.padding(20)
        }
    }
    private func icon(for item: String) -> String {
        switch item { case "Playlists": "music.note.list"; case "Albums": "square.stack"; case "Artists": "person.2"; case "Songs": "music.note"; default: "heart" }
    }
}

struct EmptyStateScreen: View {
    let title: String
    let subtitle: String
    let symbol: String
    var body: some View {
        VStack(spacing: 12) {
            Spacer()
            Image(systemName: symbol).font(.system(size: 38, weight: .light)).foregroundStyle(SonoraPalette.accent)
            Text(title).font(.system(size: 24, weight: .bold, design: .rounded)).foregroundStyle(SonoraPalette.primaryText)
            Text(subtitle).font(.system(size: 13)).foregroundStyle(SonoraPalette.secondaryText).multilineTextAlignment(.center)
            Spacer()
        }.padding(32)
    }
}
