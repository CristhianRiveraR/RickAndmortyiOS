//
//  Character.swift
//  RickAndMorty
//
//  Created by Satori Tech 253 on 05/12/25.
//

struct CharacterList: Codable {
    let results: [Character]?
}

struct Character: Codable {
    let id: Int
    let name: String
    let species: String
    let image: String
    let gender: String
    let origin: Location
    let location: Location
}

struct Location: Codable {
    let name: String
}
