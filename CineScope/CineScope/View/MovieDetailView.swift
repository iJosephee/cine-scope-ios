//
//  MovieDetailView.swift
//  CineScope
//
//  Created by Arnold Dominguez on 03/12/26.
//

import SwiftUI

struct MovieDetailView: View {
    var movie: Movie
    var body: some View {
        ScrollView {
            VStack {
                ZStack { // Backdrop
                    Image("placeholder")
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                    if let backdrop = movie.backdrop {
                        AsyncImage(url: backdrop) { phase in
                            switch phase {
                            case .success(let image):
                                // do something
                                image
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                            case .empty, .failure(_):
                                EmptyView()
                            @unknown default:
                                EmptyView()
                            }
                        }
                    }
                }
                .frame(maxWidth: .infinity)
                .frame(height: 300)
                .clipped()
                .overlay(alignment: .bottom) {
                    LinearGradient(
                        gradient: Gradient(colors: [
                            .clear,
                            .black.opacity(0.8)]),
                        startPoint: .top,
                        endPoint: .bottom
                    )
                    .frame(height: 140)
                    .frame(maxWidth: .infinity)
                }
                .overlay(alignment: .bottomLeading) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text(movie.title)
                            .font(.largeTitle)
                            .foregroundStyle(.white)
                        if let releaseDate = movie.releaseDate {
                            Text(releaseDate.formatted(date: .abbreviated, time: .omitted))
                                .foregroundStyle(.secondary)
                        }
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack {
                                ForEach(movie.genres) { genre in
                                    Text(genre.name)
                                        .padding(8)
                                        .font(.subheadline)
                                        .foregroundStyle(.white)
                                        .background(.gray)
                                        .clipShape(.capsule)
                                }
                            }
                        }
                    }
                    .padding()
                }
                VStack(spacing: 8) { // Movie Info
                    if let synopsis = movie.synopsis {
                        Text("Sinopsis")
                            .font(.title2)
                            .fontWeight(.bold)
                        Text(synopsis)
                            .font(.body)
                            .foregroundStyle(.primary)
                    }
                }
                .padding(8)
            }
        }
        
    }
}
