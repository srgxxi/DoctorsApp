//
//  DoctorDetailView.swift
//  DoctorsApp
//
//  Created by srgxxi on 22.12.2026.
//

import SwiftUI

struct DoctorDetailView: View {
    @StateObject private var viewModel: DoctorDetailViewModel
    init(doctor: Doctor) {
        _viewModel = StateObject(wrappedValue: DoctorDetailViewModel(doctor: doctor))
    }
    var body: some View {
        VStack(spacing: 26) {
            ScreenHeader(title: viewModel.title)
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading) {
                    VStack(alignment: .leading, spacing: 20) {
                        profile
                        info
                        VStack(spacing: 24) {
                            priceCard
                            Text("Проводит диагностику и лечение терапевтических больных. Осуществляет расшифровку и снятие ЭКГ. Дает рекомендации по диетологии. Доктор имеет опыт работы в России и зарубежом. Проводит консультации пациентов на английском языке.")
                                .font(.system(size: 14, weight: .regular))
                                .lineSpacing(7.29)
                                .lineLimit(5)
                        }
                    }
                }
            }
            appointmentButton
        }
        .detailScreenStyle()
    }
    
    private var profile: some View {
        HStack(spacing: 16) {
            DoctorAvatarView(avatar: viewModel.doctor.avatar)
            DoctorNameView(doctor: viewModel.doctor, spacing: 4)
        }
    }
    
    private var info: some View {
        VStack(alignment: .leading, spacing: 10) {
            infoRow(.time, viewModel.experience)
            if let category = viewModel.category {
                infoRow(.bag, category)
            }
            if let university = viewModel.university {
                infoRow(.graduate, university)
            }
            if let workplace = viewModel.workplace {
                infoRow(.geo, workplace)
            }
        }
    }
    
    private func infoRow(_ icon: ImageResource, _ text: String) -> some View {
        HStack(spacing: 12) {
            Image(icon)
                .resizable()
                .scaledToFit()
                .frame(width: 24, height: 24)
            Text(text)
                .lineLimit(2)
                .font(.system(size: 14, weight: .regular))
                .foregroundStyle(.darkGreyApp)
        }
    }
    
    private var priceCard: some View {
        NavigationLink {
            DoctorPriceView(doctor: viewModel.doctor)
        } label: {
            HStack {
                Text("Стоимость услуг")
                Spacer()
                Text(viewModel.price)
            }
            .font(.system(size: 16, weight: .semibold))
            .padding(.horizontal, 16)
            .frame(height: 60)
            .borderedCard()
        }
        .buttonStyle(.plain)
    }
    
    @ViewBuilder
    private var appointmentButton: some View {
        let label = AppointmentLabel(
            hasFreeSlots: viewModel.doctor.hasFreeSlots,
            fontSize: 15,
            height: 56
        )
        if viewModel.doctor.hasFreeSlots {
            Button {
                //
            } label: {
                label
            }
            .buttonStyle(.plain)
            .padding(.vertical, 10)
        } else {
            label
                .padding(.vertical, 10)
        }
    }
}

