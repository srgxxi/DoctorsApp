//
//  DoctorNameView.swift
//  DoctorsApp
//
//  Created by srgxxi on 23.12.2026.
//

import SwiftUI

struct DoctorNameView: View {
    let doctor: Doctor
    var spacing: CGFloat? = nil
    var body: some View {
        VStack(alignment: .leading, spacing: spacing) {
            Text(doctor.lastName)
            Text(doctor.firstAndPatronymic)
        }
        .font(.system(size: 16, weight: .semibold))
        .foregroundStyle(.blackApp)
        .lineLimit(1)
    }
}
