//
//  NetworkClient.swift
//  GlobalGivingBrazil
//

import Foundation

nonisolated protocol NetworkClientProtocol {
    /// Realiza uma requisição para `BASE_URL + path` e decodifica o JSON de retorno.
    ///
    /// - Parameters:
    ///   - path: Continuação da rota da API, ex.: `"/featured/projects"`.
    ///   - method: Método HTTP (GET, POST, PUT ou DELETE).
    ///   - parameters: Query parameters adicionais. O `api_key` é sempre incluído automaticamente.
    ///   - body: Body opcional, codificado como JSON.
    ///   - headers: Headers adicionais, somados aos headers padrão.
    ///   - responseType: Tipo `Decodable` usado para decodificar o JSON de retorno.
    func request<Response: Decodable>(
        _ path: String,
        method: HTTPMethod,
        parameters: [String: String],
        body: (any Encodable)?,
        headers: [String: String],
        responseType: Response.Type
    ) async throws(NetworkError) -> Response
}

nonisolated extension NetworkClientProtocol {
    /// Atalho com valores padrão: GET, sem parâmetros extras, sem body e sem headers extras.
    func request<Response: Decodable>(
        _ path: String,
        method: HTTPMethod = .get,
        parameters: [String: String] = [:],
        body: (any Encodable)? = nil,
        headers: [String: String] = [:],
        responseType: Response.Type = Response.self
    ) async throws(NetworkError) -> Response {
        try await request(
            path,
            method: method,
            parameters: parameters,
            body: body,
            headers: headers,
            responseType: responseType
        )
    }
}

/// Cliente de rede genérico para a API do GlobalGiving.
nonisolated struct NetworkClient: NetworkClientProtocol {
    private let configuration: APIConfiguration
    private let session: URLSession
    private let encoder: JSONEncoder
    private let decoder: JSONDecoder

    init(
        configuration: APIConfiguration = .globalGiving,
        session: URLSession = .shared,
        encoder: JSONEncoder = JSONEncoder(),
        decoder: JSONDecoder = JSONDecoder()
    ) {
        self.configuration = configuration
        self.session = session
        self.encoder = encoder
        self.decoder = decoder
    }

    func request<Response: Decodable>(
        _ path: String,
        method: HTTPMethod,
        parameters: [String: String],
        body: (any Encodable)?,
        headers: [String: String],
        responseType: Response.Type
    ) async throws(NetworkError) -> Response {
        let urlRequest = try makeRequest(
            path: path,
            method: method,
            parameters: parameters,
            body: body,
            headers: headers
        )

        let data: Data
        let response: URLResponse
        do {
            (data, response) = try await session.data(for: urlRequest)
        } catch {
            throw .transport(error)
        }

        guard let httpResponse = response as? HTTPURLResponse else {
            throw .invalidResponse
        }
        guard (200..<300).contains(httpResponse.statusCode) else {
            throw .httpError(statusCode: httpResponse.statusCode, data: data)
        }

        do {
            return try decoder.decode(Response.self, from: data)
        } catch {
            throw .decodingFailed(error)
        }
    }

    // MARK: - Montagem da requisição

    private func makeRequest(
        path: String,
        method: HTTPMethod,
        parameters: [String: String],
        body: (any Encodable)?,
        headers: [String: String]
    ) throws(NetworkError) -> URLRequest {
        guard let url = makeURL(path: path, parameters: parameters) else {
            throw .invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = method.rawValue

        // Headers padrão primeiro; headers adicionais podem sobrescrevê-los.
        for (field, value) in configuration.defaultHeaders.merging(headers, uniquingKeysWith: { _, new in new }) {
            request.setValue(value, forHTTPHeaderField: field)
        }

        if let body {
            do {
                request.httpBody = try encoder.encode(body)
            } catch {
                throw .encodingFailed(error)
            }
            if request.value(forHTTPHeaderField: "Content-Type") == nil {
                request.setValue("application/json", forHTTPHeaderField: "Content-Type")
            }
        }

        return request
    }

    /// Junta `baseURL + path` e adiciona os query parameters, sempre incluindo `api_key`.
    private func makeURL(path: String, parameters: [String: String]) -> URL? {
        let normalizedPath = path.hasPrefix("/") || path.isEmpty ? path : "/" + path
        guard var components = URLComponents(string: configuration.baseURL + normalizedPath) else {
            return nil
        }

        // `api_key` é sempre enviado e não pode ser sobrescrito pelos parâmetros adicionais.
        var queryItems = components.queryItems ?? []
        queryItems += parameters
            .filter { $0.key != "api_key" }
            .sorted { $0.key < $1.key }
            .map { URLQueryItem(name: $0.key, value: $0.value) }
        queryItems.append(URLQueryItem(name: "api_key", value: configuration.apiKey))
        components.queryItems = queryItems

        return components.url
    }
}
