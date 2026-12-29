//
//  ExploreView.swift
//  CineScope
//
//  Created by Arnold Dominguez on 15/12/26.
//

import SwiftUI

struct ExploreView: View {
    var movies: [Movie]
    @State private var searchTerm: String = ""
    
    var filteredMovies: [Movie] {
        if searchTerm.isEmpty {
            movies
        } else {
            movies.filter { $0.title.localizedStandardContains(searchTerm)}
        }
    }
    
    private let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12),
    ]
    var body: some View {
        if movies.isEmpty {
            Text("No hay películas disponibles")
        } else {
            ScrollView {
                if filteredMovies.isEmpty {
                    Text("No se encontraron películas")
                        .frame(maxWidth: .infinity)
                        .containerRelativeFrame(.vertical)
                } else {
                    LazyVGrid(columns: columns, spacing: 8) {
                        ForEach(filteredMovies) { movie in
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
            .searchable(text: $searchTerm)
            .navigationTitle("Explorar")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
