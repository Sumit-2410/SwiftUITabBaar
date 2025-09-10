//
//  ContentView.swift
//  TabBarView
//
//  Created by apple on 31/08/25.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0   // Track selected tab
    
    var body: some View {
        
        TabView(selection: $selectedTab) {
            
            HomeView()
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Home")
                }
                .tag(0)   // Give each tab a tag
            
            SearchView()
                .tabItem {
                    Image(systemName: "magnifyingglass")
                    Text("Search")
                }
                .tag(1)
            
            ProfileView()
                .tabItem {
                    Image(systemName: "person.fill")
                    Text("Profile")
                }
                .tag(2)
        }
        .onChange(of: selectedTab) { oldValue, newValue in
            // 👇 Action when tab changes
            print("Tab changed from \(oldValue) to \(newValue)")
            
            if newValue == 1 {
                print("Search tab opened — run your custom action here")
            }
        }
    }
}



struct HomeView: View {
    var body: some View {
        Text("🏠 Home Screen")
            .font(.largeTitle)
    }
}

struct SearchView: View {
    var body: some View {
        Text("🔍 Search Screen")
            .font(.largeTitle)
    }
}

struct ProfileView: View {
    var body: some View {
        Text("👤 Profile Screen")
            .font(.largeTitle)
    }
}

#Preview {
    ContentView()
}

