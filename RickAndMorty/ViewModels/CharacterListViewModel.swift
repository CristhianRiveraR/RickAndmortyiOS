//
//  CharacterListViewModel.swift
//  RickAndMorty
//
//  Created by Satori Tech 253 on 05/12/25.
//
import Foundation

enum LoadingState {
    case loading, failed, none
}

//class BaseViewModel: ObservableObject {
//    @Published var
//}

class CharacterListViewModel: ObservableObject {
    @Published var characters: [CharacterViewModel] = [CharacterViewModel]()
    @Published var loadingState: LoadingState = .none
    
    let client = HTTPClient()
    
    func getCharacters() {
        loadingState = .loading
        
        client.getCharacters { result in
            switch result {
            case .success(let characters):
                if let characters = characters {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                        self.characters = characters.map(CharacterViewModel.init)
                        self.loadingState = .none
                    }
                }
            case .failure(let error):
                print(error.localizedDescription)
                self.loadingState = .failed
            }
        }
    }
}

struct CharacterViewModel {
    
    let character: Character
    
    var id: Int {
        character.id
    }
    
    var name: String {
        character.name
    }
    
    var species: String {
        character.species
    }
    
    var image: String {
        character.image
    }
    
    var gender: String {
        character.gender
    }

    var origin: Location {
        character.origin
    }
    
    var location: Location {
        character.location
    }
    
    
}
