//
//  DoctorsPersponse.swift
//  DoctorsApp
//
//  Created by srgxxi on 21.12.2026.
//

import Foundation

struct DoctorsResponse: Decodable {
    let record: Record
}

struct Record: Decodable {
    let count: Int
    let message: String?
    let data: DataContainer
}

struct DataContainer: Decodable {
    let users: [Doctor]
}
