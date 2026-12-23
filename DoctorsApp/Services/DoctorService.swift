//
//  DoctorService.swift
//  DoctorsApp
//
//  Created by srgxxi on 21.12.2026.
//

import Foundation

final class DoctorService {
    static let shared = DoctorService()
    func loadDoctors() -> [Doctor] {
        guard let response: DoctorsResponse = loadJSONFromBundle("doctors", as: DoctorsResponse.self) else {
            return []
        }
        return response.record.data.users
    }
    private func loadJSONFromBundle<T: Decodable>(_ filename: String, as type: T.Type) -> T? {
        guard let url = Bundle.main.url(forResource: filename, withExtension: "json") else {
            print("Файл \(filename).json не найден в Bundle")
            return nil
        }
        do {
            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            return try decoder.decode(T.self, from: data)
        } catch {
            print("Ошибка при чтении/декодировании: \(error)")
            return nil
        }
    }
}
