//
//  DoctorsListViewModel.swift
//  DoctorsApp
//
//  Created by srgxxi on 21.12.2026.
//

import Foundation
import Combine

enum SortType: String, CaseIterable {
    case price = "По цене"
    case experience = "По стажу"
    case rating = "По рейтингу"
}

@MainActor
final class DoctorsListViewModel: ObservableObject {
    @Published var searchText: String = ""
    @Published var selectedSort: SortType = .price
    @Published var isDescending = true
    @Published private(set) var filteredDoctors: [Doctor] = []
    @Published private(set) var favoriteIDs: Set<String> = []
    private var allDoctors: [Doctor] = []
    init() {
        loadData()
    }
    
    func loadData() {
        allDoctors = DoctorService.shared.loadDoctors()
        applyFiltersAndSort()
        allDoctors = DoctorService.shared.loadDoctors()
        favoriteIDs = Set(allDoctors.filter(\.isFavorite).map(\.id))
    }
    
    func applyFiltersAndSort() {
        var result = allDoctors
        if !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            let query = searchText.lowercased()
            result = result.filter {
                $0.fullName.lowercased().contains(query) ||
                $0.mainSpecialization.lowercased().contains(query)
            }
        }
        switch selectedSort {
        case .price:
            result.sort { isDescending ? $0.minPrice > $1.minPrice : $0.minPrice < $1.minPrice }
        case .experience:
            result.sort { isDescending ? $0.seniority > $1.seniority : $0.seniority < $1.seniority }
        case .rating:
            result.sort { isDescending ? $0.ratingsRating > $1.ratingsRating : $0.ratingsRating < $1.ratingsRating }
        }
        filteredDoctors = result
    }
    
    func onSearchChanged() {
        applyFiltersAndSort()
    }
    
    func onSortChanged(_ sort: SortType) {
        if selectedSort == sort {
            isDescending.toggle()
        } else {
            selectedSort = sort
            isDescending = true
        }
        applyFiltersAndSort()
    }
    
    func toggleFavorite(_ doctor: Doctor) {
        favoriteIDs.formSymmetricDifference([doctor.id])
    }
}
