//
//  NetworkError.swift
//  GlobalGivingBrazil
//

import Foundation

nonisolated enum NetworkError: Error, Sendable {
    /// Não foi possível montar a URL a partir da base, path e parâmetros.
    case invalidURL
    /// Falha ao codificar o body da requisição.
    case encodingFailed(any Error)
    /// A resposta recebida não é HTTP.
    case invalidResponse
    /// O servidor respondeu com status fora da faixa 2xx.
    case httpError(statusCode: Int, data: Data)
    /// Falha ao decodificar o JSON de retorno.
    case decodingFailed(any Error)
    /// Erro de transporte (sem conexão, timeout etc.).
    case transport(any Error)
}
