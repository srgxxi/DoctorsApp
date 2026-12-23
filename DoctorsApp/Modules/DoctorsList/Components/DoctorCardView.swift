//
//  DoctorCardView.swift
//  DoctorsApp
//
//  Created by srgxxi on 22.12.2026.
//

import SwiftUI

struct DoctorCardView: View {
    let doctor: Doctor
    var isFavorite = false
    var onLike: () -> Void = {}
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            HStack(alignment: .top, spacing: 16) {
                DoctorAvatarView(avatar: doctor.avatar)
                info
                Spacer()
                likeButton
            }
            AppointmentLabel(hasFreeSlots: doctor.hasFreeSlots)
        }
        .padding(EdgeInsets(top: 20, leading: 16, bottom: 16, trailing: 16))
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
    
    private var info: some View {
        VStack(alignment: .leading, spacing: 8) {
            DoctorNameView(doctor: doctor)
            StarRatingView(rating: doctor.ratingsRating)
            Text("\(doctor.mainSpecialization)・\(doctor.experienceText)")
                .font(.system(size: 14, weight: .regular))
                .foregroundStyle(.darkGreyApp)
            Text(doctor.priceText)
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(.blackApp)
        }
    }
    
    private var likeButton: some View {
        Button(action: onLike) {
            Image(.like)
                .resizable()
                .scaledToFit()
                .foregroundStyle(isFavorite ? .pinkApp : .silver)
                .frame(width: 24, height: 24)
        }
    }
}
