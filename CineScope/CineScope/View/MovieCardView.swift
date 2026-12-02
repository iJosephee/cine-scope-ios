//
//  MovieCardView.swift
//  CineScope
//
//  Created by Arnold Dominguez on 01/12/26.
//

import SwiftUI

struct MovieCardView: View {
    var movie: Movie
    var body: some View {
        ZStack {
            Image("placeholder")
                .resizable()
                .aspectRatio(contentMode: .fill)
            if let poster = movie.poster {
                AsyncImage(url: poster) { phase in
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                    case .empty, .failure(_):
                        EmptyView()
                    @unknown default: // Compiler warns if new phase was addedf
                        EmptyView()
                    }
                }
                .frame(width: 200, height: 300)
            }
        }
        .frame(width: 200, height: 300)
        .clipped()
    }
}
