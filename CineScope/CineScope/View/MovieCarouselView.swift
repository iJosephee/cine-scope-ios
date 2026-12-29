//
//  MovieCarouselView.swift
//  CineScope
//
//  Created by Arnold Dominguez on 03/12/26.
//

import SwiftUI

struct MovieCarouselView: View {
    var movies: [Movie]
    var body: some View {
        ScrollView(.horizontal) {
            LazyHStack {
                ForEach(movies) { movie in
                    NavigationLink {
                        MovieDetailView(movie: movie)
                    } label: {
                        MovieCardView(movie: movie)
                            .aspectRatio(2/3, contentMode: .fit)
                    }
                }
            }
            .padding(.horizontal, 8)
        }
        .scrollIndicators(.hidden)
    }
}
