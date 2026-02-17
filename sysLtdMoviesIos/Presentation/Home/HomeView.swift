

import SwiftUI

struct HomeView: View {
    @StateObject var viewModel: HomeViewModel

    let container: DependencyContainer

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Spacer()

                Image(systemName: "film")
                    .font(.system(size: 64))
                    .foregroundStyle(Color("BrandPrimary"))
                    .accessibilityHidden(true)

                Text("movies_app_title")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Button {
                    viewModel.showMoviesList()
                } label: {
                    Label("show_list_of_movies", systemImage: "list.and.film")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color("BrandPrimary"))
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .padding(.horizontal, 32)
                .accessibilityIdentifier("showMoviesButton")

                Spacer()
            }
            .background(Color("AppBackground").ignoresSafeArea())
            .navigationTitle("movies_app_title")
            .navigationDestination(isPresented: $viewModel.navigateToTrailer) {
                if let movieId = viewModel.selectedMovieId {
                    TrailerView(
                        viewModel: container.makeTrailerViewModel(movieId: movieId)
                    )
                }
            }
        }
    }
}
