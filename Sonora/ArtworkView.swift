import SwiftUI

struct ArtworkView: View {
    var size: CGFloat
    var colors: [Color] = SonoraAlbum.featured.colors

    var body: some View {
        ZStack {
            LinearGradient(colors: colors, startPoint: .topLeading, endPoint: .bottomTrailing)
            Circle()
                .fill(.white.opacity(0.13))
                .frame(width: size * 0.78, height: size * 0.78)
                .blur(radius: size * 0.04)
                .offset(x: size * 0.20, y: -size * 0.16)
            RoundedRectangle(cornerRadius: size * 0.08)
                .fill(.black.opacity(0.24))
                .frame(width: size * 0.54, height: size * 0.78)
                .rotationEffect(.degrees(-16))
                .overlay {
                    VStack(spacing: 2) {
                        Text("LINKIN")
                        Text("PARK")
                    }
                    .font(.system(size: size * 0.105, weight: .black, design: .rounded))
                    .tracking(size * 0.008)
                    .foregroundStyle(.white.opacity(0.92))
                    .rotationEffect(.degrees(-16))
                }
            Image(systemName: "sparkle")
                .font(.system(size: size * 0.12, weight: .light))
                .foregroundStyle(.white.opacity(0.75))
                .offset(x: size * 0.30, y: size * 0.32)
        }
        .frame(width: size, height: size)
        .clipShape(RoundedRectangle(cornerRadius: max(7, size * 0.035), style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: max(7, size * 0.035)).stroke(.white.opacity(0.08), lineWidth: 1))
    }
}
