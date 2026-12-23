//
//  ScreenHeader.swift
//  DoctorsApp
//
//  Created by srgxxi on 23.12.2026.
//

import SwiftUI

struct ScreenHeader: View {
    let title: String
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        ZStack {
            Text(title)
                .font(.system(size: 20, weight: .medium))
                .foregroundStyle(.blackApp)
            HStack {
                Button {
                    dismiss()
                } label: {
                    Image(.backButton)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 12, height: 20.5)
                }
                Spacer()
            }
        }
    }
}
