//
//  AppointmentLabel.swift
//  DoctorsApp
//
//  Created by srgxxi on 23.12.2026.
//

import SwiftUI

struct AppointmentLabel: View {
    let hasFreeSlots: Bool
    var fontSize: CGFloat = 16
    var height: CGFloat? = nil
    var body: some View {
        Text(hasFreeSlots ? "Записаться" : "Нет свободного расписания")
            .font(.system(size: fontSize, weight: .semibold))
            .foregroundStyle(hasFreeSlots ? .white : .blackApp)
            .frame(maxWidth: .infinity)
            .padding(.vertical, height == nil ? 15 : 0)
            .frame(height: height)
            .background(hasFreeSlots ? .pinkApp : .greyApp)
            .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}
