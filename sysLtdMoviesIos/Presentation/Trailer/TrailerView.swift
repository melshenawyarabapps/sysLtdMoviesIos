
import SwiftUI

struct TrailerView: View {
    @StateObject var viewModel: TrailerViewModel

    var body: some View {
        VStack(spacing: 0) {
            switch viewModel.state {
            case .loading:
                ProgressView("loading")
                    .accessibilityIdentifier("loadingIndicator")
                    .frame(maxWidth: .infinity, maxHeight: .infinity)

            case .noVideos:
                VStack(spacing: 16) {
                    Image(systemName: "video.slash")
                        .font(.system(size: 48))
                        .foregroundStyle(.secondary)
                        .accessibilityHidden(true)

                    Text("no_videos_found")
                        .font(.title2)
                        .foregroundStyle(.secondary)
                        .accessibilityIdentifier("noVideosText")
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)

            case .playing(let videoKey):
                YouTubePlayerView(videoKey: videoKey)
                    .accessibilityIdentifier("youtubePlayer")

            case .error(let message):
                VStack(spacing: 16) {
                    Image(systemName: "exclamationmark.triangle")
                        .font(.system(size: 48))
                        .foregroundStyle(.orange)
                        .accessibilityHidden(true)

                    Text(message)
                        .font(.body)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                        .accessibilityIdentifier("errorText")

                    Button("retry") {
                        viewModel.fetchTrailer()
                    }
                    .accessibilityIdentifier("retryButton")
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
        .navigationTitle("trailer")
        .navigationBarTitleDisplayMode(.inline)
        .alert("no_videos_alert_title", isPresented: $viewModel.showNoVideosAlert) {
            Button("ok", role: .cancel) {}
        } message: {
            Text("no_videos_found")
        }
        .onAppear {
            viewModel.fetchTrailer()
        }
    }
}
