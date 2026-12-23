//
//  View+Extensions.swift
//  DoctorsApp
//
//  Created by srgxxi on 23.12.2026.
//

import SwiftUI

extension View {
    func borderedCard() -> some View {
        background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .overlay {
                RoundedRectangle(cornerRadius: 8)
                    .strokeBorder(.greyApp, lineWidth: 1)
            }
    }
    
    func detailScreenStyle() -> some View {
        padding(.top, 11)
            .padding(.horizontal, 16)
            .background(.lightGrayApp)
            .toolbar(.hidden, for: .navigationBar)
    }
}
