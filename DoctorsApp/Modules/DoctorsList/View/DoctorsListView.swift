//
//  DoctorsListView.swift
//  DoctorsApp
//
//  Created by srgxxi on 22.12.2026.
//

import SwiftUI

struct DoctorsListView: View {
    @ObservedObject var viewModel: DoctorsListViewModel
    var body: some View {
        NavigationStack {
            VStack {
                VStack(spacing: 25) {
                    Text("Педиатры")
                        .foregroundStyle(.blackApp)
                        .font(.system(size: 20, weight: .medium))
                    VStack(spacing: 16) {
                        SearchBar(text: $viewModel.searchText)
                            .onChange(of: viewModel.searchText) { _, _ in
                                viewModel.onSearchChanged()
                            }
                        VStack(spacing: 24) {
                            SortButtons(selected: $viewModel.selectedSort, isDescending: viewModel.isDescending) { sort in
                                viewModel.onSortChanged(sort)
                            }
                            ScrollView(showsIndicators: false) {
                                LazyVStack(spacing: 16) {
                                    ForEach(viewModel.filteredDoctors) { doctor in
                                        NavigationLink {
                                            DoctorDetailView(doctor: doctor)
                                        } label: {
                                            DoctorCardView(
                                                doctor: doctor,
                                                isFavorite: viewModel.favoriteIDs.contains(doctor.id),
                                                onLike: { viewModel.toggleFavorite(doctor) }
                                            )
                                        }
                                        .buttonStyle(.plain)
                                    }
                                }
                            }
                        }
                    }
                }
            }
            .padding(.top, 11)
            .padding(.horizontal, 16)
            .background(.lightGrayApp)
        }
    }
}
