//
//  DoctorAvatarView.swift
//  DoctorsApp
//
//  Created by srgxxi on 23.12.2026.
//

import SwiftUI

struct DoctorAvatarView: View {
    let avatar: String?
    var body: some View {
        AsyncImage(url: URL(string: avatar ?? "")) { image in
            image.resizable().scaledToFill()
        } placeholder: {
            Circle().fill(.greyApp)
        }
        .frame(width: 50, height: 50)
        .clipShape(Circle())
    }
}
