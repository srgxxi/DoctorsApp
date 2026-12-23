//
//  DoctorDetailViewModel.swift
//  DoctorsApp
//
//  Created by srgxxi on 23.12.2026.
//

import Foundation
import Combine

@MainActor
final class DoctorDetailViewModel: ObservableObject {
    let doctor: Doctor
    init(doctor: Doctor) {
        self.doctor = doctor
    }
    var title: String { doctor.mainSpecialization }
    var experience: String { "Опыт работы: \(doctor.experienceYears)" }
    var category: String? {
        switch doctor.categoryLabel {
        case "высшая": return "Врач высшей категории"
        case "первая": return "Врач первой категории"
        case "вторая": return "Врач второй категории"
        default: return nil
        }
    }
    
    var university: String? {
        doctor.educationTypeLabel?.name ?? doctor.higherEducation.first?.university
    }
    
    var workplace: String? {
        let current = doctor.workExpirience.first { $0.untilNow == true }
        return (current ?? doctor.workExpirience.first)?.organization
    }
    
    var price: String { doctor.priceText }
}
