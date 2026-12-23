//
//  MainTabView.swift
//  DoctorsApp
//
//  Created by srgxxi on 21.12.2026.
//

import SwiftUI

struct MainTabView: View {
    @State private var selectedTab: AppTab = .home
    @State private var doctorsViewModel = DoctorsListViewModel()
    var body: some View {
        VStack(spacing: 0) {
            Group {
                switch selectedTab {
                case .home:
                    DoctorsListView(viewModel: doctorsViewModel)
                case .appointments:
                    AppointmentsView()
                case .chat:
                    ChatView()
                case .profile:
                    ProfileView()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            CustomTabBar(selectedTab: $selectedTab)
        }
        .ignoresSafeArea(.keyboard)
    }
}

#Preview {
    MainTabView()
}
