//
//  ContentView.swift
//  RickAndMorty
//
//  Created by Satori Tech 253 on 05/12/25.
//

import SwiftUI

struct ContentView: View {
    
    @ObservedObject private var charactersVM: CharacterListViewModel
    
    init() {
        self.charactersVM = CharacterListViewModel()
        charactersVM.getCharacters()
    }
    
    var body: some View {
        
        VStack {
            switch charactersVM.loadingState {
            case .loading:
                LoadingView()
            case .failed:
                ErrorView()
            case .none:
                CharacterListView(characters: charactersVM.characters)
            }
        }
        .navigationBarTitle("Characters")
        .padding()
        .embedNavigationView()
        
        
        
    }
}

#Preview {
    ContentView()
}
