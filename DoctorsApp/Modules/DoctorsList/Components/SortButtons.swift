//
//  SortButtons.swift
//  DoctorsApp
//
//  Created by srgxxi on 22.12.2026.
//

import SwiftUI

struct SortButtons: View {
    @Binding var selected: SortType
    var isDescending: Bool
    var onSelect: (SortType) -> Void
    private let shape = RoundedRectangle(cornerRadius: 8)
    private let lineColor = Color.greyApp
    var body: some View {
        HStack(spacing: 0) {
            ForEach(SortType.allCases, id: \.self) { sort in
                Button {
                    onSelect(sort)
                } label: {
                    HStack(alignment: .center,spacing: 6) {
                        Text(sort.rawValue)
                        if selected == sort {
                            Image(isDescending ? "arrowDown" : "arrowUp")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 5, height: 10)
                        }
                    }
                    .font(.system(size: 14, weight: selected == sort ? .semibold : .regular))
                    .foregroundStyle(selected == sort ? .white : .darkGreyApp)
                    .padding(.vertical, 7)
                    .frame(maxWidth: .infinity)
                    .background(selected == sort ? .pinkApp : .white)
                }
                .buttonStyle(.plain)
                .overlay(alignment: .leading) {
                    if showsDivider(before: sort) {
                        lineColor.frame(width: 1)
                    }
                }
            }
        }
        .clipShape(shape)
        .overlay {
            shape.strokeBorder(lineColor, lineWidth: 1)
        }
    }
    private func showsDivider(before sort: SortType) -> Bool {
        let all = Array(SortType.allCases)
        guard let index = all.firstIndex(of: sort), index > 0 else { return false }
        return sort != selected && all[index - 1] != selected
    }
}
