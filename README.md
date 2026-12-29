# Sonora for iOS — native port foundation

An independent SwiftUI iOS port inspired by Sonora's desktop visual identity. The upstream desktop project remains untouched.

## Current vertical slice
- Dark Sonora-inspired palette and compact mobile navigation
- Home page with featured album, artwork-led cards, and recently played tracks
- Album detail page with blurred color backdrop, oversized cover, metadata, and track list
- Mini-player and full-screen Now Playing screen
- Queue sheet and lyrics placeholder
- Search and library navigation scaffolds
- GitHub Actions workflow that builds an unsigned IPA artifact

## Build
Open `Sonora-iOS.xcodeproj` in Xcode, select the Sonora target, and build for an iPhone simulator or device. The GitHub Actions workflow builds an unsigned IPA and uploads it as an artifact.

## Important status
This is the first UI foundation, not yet a complete streaming client. Playback currently uses mock track data; provider sign-in, real catalog APIs, audio playback, background audio, persistence, synced lyrics, and downloads are not implemented yet. The generated cover is a placeholder, not original album artwork.

## Upstream
Based on the navigation and player concepts in [sonorahq/sonora](https://github.com/sonorahq/sonora). Sonora is GPL-3.0-or-later; review and preserve upstream license/attribution obligations when porting or reusing code.
