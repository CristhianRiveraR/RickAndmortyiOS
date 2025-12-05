//
//  CharacterDetailView.swift
//  RickAndMorty
//
//  Created by Satori Tech 253 on 05/12/25.
//

import SwiftUI

struct CharacterDetailView: View {
    
    let characterVM: CharacterViewModel
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 10) {
                AsyncImage(url: URL(string: characterVM.image)) { image in
                    image.image?.resizable()
                }.frame(width: .infinity, height: 300)
                    .cornerRadius(6)
                
                Text("Nombre: \(characterVM.name)")
                    .font(.headline)
                
                Text("Especie: \(characterVM.species)")
                    .font(.headline)
                
                    
                
                Text("Género: \(characterVM.gender)")
                    .font(.headline)
                
                
                Text("Estado: \(characterVM.location.name)")
                    .font(.headline)
                
                Text("Origen: \(characterVM.origin.name)")
                    .font(.headline)
    
            }.padding()
                .navigationBarTitle(self.characterVM.name)
        }
    
    }
}

//#Preview {
//    CharacterDetailView()
//}
