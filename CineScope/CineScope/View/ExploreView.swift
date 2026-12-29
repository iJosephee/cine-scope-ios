//
//  ExploreView.swift
//  CineScope
//
//  Created by Arnold Dominguez on 15/12/26.
//

import SwiftUI

struct ExploreView: View {
    var movies: [Movie]
    private let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12),
    ]
    var body: some View {
        if movies.isEmpty {
            Text("No hay películas disponibles")
        } else {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 8) {
                    ForEach(movies) { movie in
                        NavigationLink {
                            MovieDetailView(movie: movie)
                        } label: {
                            MovieCardView(movie: movie)
                        }
                    }
                }
                .padding(.horizontal, 12)
            }
        }
    }
}
