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
        VStack {
            Text(movie.title)
                .font(.title)
            if let synopsis = movie.synopsis {
                Text(synopsis)
                    .font(.subheadline)
            }
        }
    }
}
