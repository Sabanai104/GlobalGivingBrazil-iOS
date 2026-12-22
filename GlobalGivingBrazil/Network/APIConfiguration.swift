//
//  APIConfiguration.swift
//  GlobalGivingBrazil
//

import Foundation

/// Configuração base da API pública do GlobalGiving.
nonisolated struct APIConfiguration: Sendable {
    let baseURL: String
    let apiKey: String
    /// Headers enviados em todas as requisições.
    let defaultHeaders: [String: String]

    static let globalGiving = APIConfiguration(
        baseURL: "https://api.globalgiving.org/api/public/projectservice",
        apiKey: Self.bundledAPIKey,
        defaultHeaders: ["Accept": "application/json"]
    )

    /// Lida do Info.plist, que recebe o valor de `GLOBALGIVING_API_KEY` em
    /// `Config/Secrets.xcconfig` (fora do git). Veja `Config/Secrets.example.xcconfig`.
    private static var bundledAPIKey: String {
        let key = Bundle.main.object(forInfoDictionaryKey: "GlobalGivingAPIKey") as? String ?? ""
        if key.isEmpty {
            assertionFailure("GLOBALGIVING_API_KEY ausente: crie Config/Secrets.xcconfig a partir do exemplo.")
        }
        return key
    }
}
