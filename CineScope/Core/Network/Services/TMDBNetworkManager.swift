//
//  TMDBNetworkManager.swift
//  CineScope
//
//  Created by Agah Ozdemir on 4.08.2025.
//

import Foundation

enum NetworkError: Error {
    case badURL
    case invalidResponse
    case httpStatus(Int)
    case decoding(Error)
    case underlying(Error)
}

final class TMDBNetworkManager {

    static let shared = TMDBNetworkManager()
    private init() {}

    // MARK: - Config
    private let baseURL = "https://api.themoviedb.org/3"
    private lazy var session: URLSession = {
        let config = URLSessionConfiguration.default
        config.timeoutIntervalForRequest = 15
        config.timeoutIntervalForResource = 30
        return URLSession(configuration: config)
    }()

    private func mergedQuery(_ raw: [String: String], language: String?) -> [URLQueryItem] {
        var dict = raw
        if dict["language"] == nil {
            dict["language"] = language ?? TMDBLanguage.current
        }
        return dict.map { URLQueryItem(name: $0.key, value: $0.value) }
    }

    // MARK: - Generic Request (tek deneme)
    func request<T: Decodable>(
        endpoint: String,
        queryItems: [String: String] = [:],
        languageStrategy: TMDBLanguageStrategy = .automatic
    ) async throws -> T {
        let lang: String? = {
            switch languageStrategy {
            case .automatic:          return TMDBLanguage.current
            case .explicit(let code): return code
            case .preferredThenEnglish:
                return TMDBLanguage.current
            }
        }()

        guard var components = URLComponents(string: baseURL + endpoint) else {
            throw NetworkError.badURL
        }

        let apiKey = Bundle.main.tmdbAPIKey
        var items = mergedQuery(queryItems, language: lang)
        items.append(URLQueryItem(name: "api_key", value: apiKey))
        components.queryItems = items

        guard let url = components.url else { throw NetworkError.badURL }

        do {
            let (data, response) = try await session.data(from: url)
            guard let http = response as? HTTPURLResponse else { throw NetworkError.invalidResponse }
            guard (200...299).contains(http.statusCode) else { throw NetworkError.httpStatus(http.statusCode) }

            do {
                return try makeDecoder().decode(T.self, from: data)
            } catch {
                throw NetworkError.decoding(error)
            }
        } catch let netErr as NetworkError {
            throw netErr
        } catch {
            throw NetworkError.underlying(error)
        }
    }

    func requestWithEnglishFallback<T: Decodable>(
        endpoint: String,
        queryItems: [String: String] = [:],
        isContentInsufficient: (T) -> Bool
    ) async throws -> T {
        let first: T = try await request(
            endpoint: endpoint,
            queryItems: queryItems,
            languageStrategy: .automatic
        )

        if isContentInsufficient(first) {
            let en: T = try await request(
                endpoint: endpoint,
                queryItems: queryItems,
                languageStrategy: .explicit(TMDBLanguage.english)
            )
            return en
        }

        return first
    }

    func makeDecoder() -> JSONDecoder {
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return decoder
    }
}

// MARK: - Image Helper
extension TMDBNetworkManager {
    static func makeImageURL(path: String?, size: TMDBImageSize = .w500) -> URL? {
        guard let path = path else { return nil }
        return URL(string: "https://image.tmdb.org/t/p/\(size.rawValue)\(path)")
    }
}
