//
//  View+Extensions.swift
//  RickAndMorty
//
//  Created by Satori Tech 253 on 05/12/25.
//
import SwiftUI

extension View {
    
    func embedNavigationView() -> some View {
        return NavigationView { self }
    }
}
