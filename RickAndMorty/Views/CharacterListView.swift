//
//  CharacterListView.swift
//  RickAndMorty
//
//  Created by Satori Tech 253 on 05/12/25.
//

import SwiftUI

struct CharacterListView: View {
    
    let characters: [CharacterViewModel]
    
    var body: some View {
    
        List(self.characters, id: \.id) { character in
            
            NavigationLink(destination: CharacterDetailView(characterVM: character)) {
                CharacterListCell(character: character)
            }
           
        }
        
    }
}


struct CharacterListCell: View {
    
    let character: CharacterViewModel
    
    var body: some View {
        HStack {
            
            AsyncImage(url: URL(string: character.image)) { image in
                image.image?.resizable()
            }.frame(width: 100, height: 120)
                .cornerRadius(6)
            
//            Image(systemName: "square.and.arrow.up")
//                .frame(width: 100, height: 120)
//                .cornerRadius(6)
            
            VStack(alignment: .leading) {
                Text("Nombre: \(character.name)")
                    .font(.headline)
                
                Text("Especie: \(character.species)")
                    .font(.headline)
            }.padding(5)
            
            Spacer()
        }.contentShape(Rectangle())
    }
}

//#Preview {
//    CharacterListView(characters: [CharacterViewModel(character: Character(id: 1, name: "Rick", species: "Human", image: ""))])
//}
