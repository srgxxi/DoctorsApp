//
//  Doctor.swift
//  DoctorsApp
//
//  Created by srgxxi on 21.12.2026.
//

import Foundation

struct Doctor: Identifiable, Decodable, Hashable {
    let id: String
    let slug: String?
    let firstName: String
    let patronymic: String?
    let lastName: String
    let gender: String?
    let genderLabel: String?
    let specialization: [Specialization]
    let ratings: [Rating]
    let ratingsRating: Double
    let seniority: Int
    let textChatPrice: Int
    let videoChatPrice: Int
    let homePrice: Int
    let hospitalPrice: Int
    let avatar: String?
    let nearestReceptionTime: Int?
    let freeReceptionTime: [FreeTime]
    let educationTypeLabel: EducationLabel?
    let higherEducation: [Education]
    let workExpirience: [WorkExperience]
    let advancedTraining: [AdvancedTraining]
    let rank: Int
    let rankLabel: String?
    let scientificDegree: Int
    let scientificDegreeLabel: String?
    let category: Int
    let categoryLabel: String?
    let isFavorite: Bool
    
    enum CodingKeys: String, CodingKey {
        case id, slug
        case firstName = "first_name"
        case patronymic
        case lastName = "last_name"
        case gender
        case genderLabel = "gender_label"
        case specialization
        case ratings
        case ratingsRating = "ratings_rating"
        case seniority
        case textChatPrice = "text_chat_price"
        case videoChatPrice = "video_chat_price"
        case homePrice = "home_price"
        case hospitalPrice = "hospital_price"
        case avatar
        case nearestReceptionTime = "nearest_reception_time"
        case freeReceptionTime = "free_reception_time"
        case educationTypeLabel = "education_type_label"
        case higherEducation = "higher_education"
        case workExpirience = "work_expirience"
        case advancedTraining = "advanced_training"
        case rank
        case rankLabel = "rank_label"
        case scientificDegree = "scientific_degree"
        case scientificDegreeLabel = "scientific_degree_label"
        case category
        case categoryLabel = "category_label"
        case isFavorite = "is_favorite"
    }
    
    var fullName: String {
        [lastName, firstName, patronymic]
            .compactMap { $0 }
            .filter { !$0.isEmpty }
            .joined(separator: " ")
    }
    
    var mainSpecialization: String {
        specialization.first?.name ?? "Врач"
    }
    
    var minPrice: Int {
        let prices = [textChatPrice, videoChatPrice, homePrice, hospitalPrice].filter { $0 > 0 }
        return prices.min() ?? 0
    }
    
    var hasFreeSlots: Bool {
        nearestReceptionTime != nil || !freeReceptionTime.isEmpty
    }
    
    var firstAndPatronymic: String {
        [firstName, patronymic]
            .compactMap { $0 }
            .joined(separator: " ")
    }
    
    var priceText: String {
        "от \(minPrice) ₽"
    }
    
    var experienceYears: String {
        "\(seniority) \(yearsWord(seniority))"
    }
    
    var experienceText: String {
        "стаж \(experienceYears)"
    }
    
    private func yearsWord(_ n: Int) -> String {
        let n = abs(n) % 100
        let n1 = n % 10
        if n > 10 && n < 20 { return "лет" }
        if n1 > 1 && n1 < 5 { return "года" }
        if n1 == 1 { return "год" }
        return "лет"
    }
}

struct Specialization: Codable, Hashable {
    let id: Int
    let name: String
    let isModerated: Bool?
    
    enum CodingKeys: String, CodingKey {
        case id, name
        case isModerated = "is_moderated"
    }
}

struct Rating: Codable, Hashable {
    let id: Int
    let name: String
    let value: Double
}

struct FreeTime: Codable, Hashable {
    let time: Int
}

struct EducationLabel: Codable, Hashable {
    let id: Int?
    let name: String?
}

struct Education: Codable, Hashable {
    let id: Int
    let university: String?
    let specialization: String?
    let qualification: String?
    let startDate: Int?
    let endDate: Int?
    let untilNow: Bool?
    let isModerated: Bool?
    
    enum CodingKeys: String, CodingKey {
        case id, university, specialization, qualification
        case startDate = "start_date"
        case endDate = "end_date"
        case untilNow = "until_now"
        case isModerated = "is_moderated"
    }
}

struct WorkExperience: Codable, Hashable {
    let id: Int
    let organization: String?
    let position: String?
    let startDate: Int?
    let endDate: Int?
    let untilNow: Bool?
    let isModerated: Bool?
    
    enum CodingKeys: String, CodingKey {
        case id, organization, position
        case startDate = "start_date"
        case endDate = "end_date"
        case untilNow = "until_now"
        case isModerated = "is_moderated"
    }
}

struct AdvancedTraining: Codable, Hashable {
    let id: Int
    let organization: String?
    let position: String?
    let endDate: Int?
    let file: String?
    let isModerated: Bool?
    
    enum CodingKeys: String, CodingKey {
        case id, organization, position
        case endDate = "end_date"
        case file
        case isModerated = "is_moderated"
    }
}
