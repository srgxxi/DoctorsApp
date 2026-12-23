//
//  SearchBar.swift
//  DoctorsApp
//
//  Created by srgxxi on 22.12.2026.
//

import SwiftUI

struct SearchBar: View {
    @Binding var text: String
    var body: some View {
        HStack(spacing: 5.86) {
            Image(.search)
                .resizable()
                .scaledToFit()
                .frame(width: 24, height: 22)
            TextField("Поиск", text: $text)
                .font(.system(size: 14, weight: .regular))
        }
        .padding(.vertical, 7)
        .padding(.leading, 5)
        .borderedCard()
    }
}
