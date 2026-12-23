//
//  CustomTabBar.swift
//  DoctorsApp
//
//  Created by srgxxi on 21.12.2026.
//

import SwiftUI

enum AppTab: Int, CaseIterable {
    case home, appointments, chat, profile
    var title: String {
        switch self {
        case .home:
            return "Главная"
        case .appointments:
            return "Приёмы"
        case .chat:
            return "Чат"
        case .profile:
            return "Профиль"
        }
    }
    
    var icon: String {
        switch self {
        case .home:
            return "house"
        case .appointments:
            return "calendar"
        case .chat:
            return "chat"
        case .profile:
            return "profile"
        }
    }
}

struct CustomTabBar: View {
    @Binding var selectedTab: AppTab
    var body: some View {
        HStack(alignment: .bottom) {
            ForEach(AppTab.allCases, id: \.rawValue) { tab in
                Button {
                    selectedTab = tab
                } label: {
                    VStack(spacing: 1) {
                        if tab == .appointments {
                            Image(selectedTab == tab ? "calendarPink" : "calendar")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 32, height: 32)
                        } else {
                            Image(tab.icon)
                                .resizable()
                                .scaledToFit()
                                .frame(
                                    width: tab == .chat ? 23 : 32,
                                    height: tab == .chat ? 23 : 32
                                )
                                .foregroundStyle(selectedTab == tab ? .pinkApp : .gray)
                                .padding(.bottom, tab == .chat ? 2 : 0)
                        }
                        Text(tab.title)
                            .font(.system(size: 12, weight: .regular))
                            .foregroundStyle(.darkGreyApp)
                    }
                    .frame(maxWidth: .infinity)
                }
            }
        }
        .padding(.top, 13)
        .background(.white)
        .overlay(alignment: .top) {
            Rectangle()
                .fill(.greyApp)
                .frame(height: 1)
        }
    }
}
