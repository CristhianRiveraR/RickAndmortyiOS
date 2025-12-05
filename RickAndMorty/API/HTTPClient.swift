//
//  HTTPClient.swift
//  RickAndMorty
//
//  Created by Satori Tech 253 on 05/12/25.
//
import Foundation

enum NetworkError: Error {
    case badURL
    case noData
    case decodingError
}


class HTTPClient {
    
    func getCharacters(completion: @escaping(Result<[Character]?,NetworkError>) -> Void) {
        guard let url = URL(string: "https://rickandmortyapi.com/api/character") else {
            return completion(.failure(.badURL))
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            
            guard let data = data, error == nil else {
                return completion(.failure(.noData))
            }
            
            guard let charactersResponse = try? JSONDecoder().decode(CharacterList.self, from: data) else {
                return completion(.failure(.decodingError))
            }
            
            return completion(.success(charactersResponse.results))
            
        }.resume()
    }
}
