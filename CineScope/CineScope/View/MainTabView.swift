//
//  MainTabView.swift
//  CineScope
//
//  Created by Arnold Dominguez on 15/12/26.
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        if #available(iOS 18, *) {
            TabView {
                Tab("Inicio", systemImage: "house.fill") {
                    NavigationStack {
                        HomeView()
                    }
                }
                Tab("Explorar", systemImage: "safari.fill") {
                    NavigationStack {
                        ExploreView(movies: MockMovieProvider.getMovies())
                    }
                }
                Tab("Mi Colección", systemImage: "heart.fill") {
                    NavigationStack {
                        CollectionView()
                    }
                }
            }
        } else {
            TabView {
                NavigationStack {
                    HomeView()
                }
                .tabItem {
                    Label("Inicio", systemImage: "house.fill")
                }
                NavigationStack {
                    ExploreView(movies: MockMovieProvider.getMovies())
                }
                .tabItem {
                    Label("Explorar", systemImage: "safari.fill")
                }
                NavigationStack {
                    CollectionView()
                }
                .tabItem {
                    Label("Mi Colección", systemImage: "heart.fill")
                 }
            }
        }
    }
}
