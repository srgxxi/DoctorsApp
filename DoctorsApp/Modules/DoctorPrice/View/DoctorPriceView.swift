//
//  DoctorPriceView.swift
//  DoctorsApp
//
//  Created by srgxxi on 22.12.2026.
//

import SwiftUI

struct DoctorPriceView: View {
    let doctor: Doctor
    var body: some View {
        VStack(spacing: 28) {
            ScreenHeader(title: "Стоимость услуг")
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 24) {
                    if doctor.videoChatPrice > 0 {
                        section("Видеоконсультация", subtitle: "30 мин", price: doctor.videoChatPrice)
                    }
                    if doctor.textChatPrice > 0 {
                        section("Чат с врачом", subtitle: "30 мин", price: doctor.textChatPrice)
                    }
                    if doctor.hospitalPrice > 0 {
                        section("Приём в клинике", subtitle: "В клинике", price: doctor.hospitalPrice)
                    }
                }
            }
        }
        .detailScreenStyle()
    }
    
    private func section(_ title: String, subtitle: String, price: Int) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.system(size: 16, weight: .semibold))
            HStack {
                Text(subtitle)
                    .font(.system(size: 16, weight: .regular))
                Spacer()
                Text("\(price) ₽")
                    .font(.system(size: 16, weight: .semibold))
            }
            .foregroundStyle(.blackApp)
            .padding(.horizontal, 16)
            .frame(height: 56)
            .borderedCard()
        }
    }
}
