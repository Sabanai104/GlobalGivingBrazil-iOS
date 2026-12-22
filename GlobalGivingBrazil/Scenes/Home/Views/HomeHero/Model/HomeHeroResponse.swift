//
//  HomeHeroModel.swift
//  GlobalGivingBrazil
//
//  Created by Gabriel Sabanai on 19/12/26.
//

nonisolated struct HomeHeroResponse: Decodable, Sendable {
    let projects: Projects?

    struct Projects: Decodable, Sendable {
        let project: [Project]?
        let numberFound: Int?
    }

    struct Project: Decodable, Sendable {
        let id: Int?
        let organization: Organization?
        let active: Bool?
        let title: String?
        let summary: String?
        let contactName: String?
        let contactAddress: String?
        let contactAddress2: String?
        let contactCity: String?
        let contactState: String?
        let contactPostal: String?
        let contactCountry: String?
        let contactUrl: String?
        let projectLink: String?
        let progressReportLink: String?
        let themeName: String?
        let country: String?
        let iso3166CountryCode: String?
        let region: String?
        let goal: Double?
        let funding: Double?
        let remaining: Double?
        let numberOfDonations: Int?
        let status: String?
        let need: String?
        let longTermImpact: String?
        let activities: String?
        let additionalDocumentation: String?
        let imageLink: String?
        let imageGallerySize: Int?
        let videos: Videos?
        let longitude: Double?
        let latitude: Double?
        let approvedDate: String?
        let donationOptions: DonationOptions?
        let modifiedDate: String?
        let numberOfReports: Int?
        let dateOfMostRecentReport: String?
        let themes: Themes?
        let image: Image?
        /// Conteúdo em HTML.
        let howDonationsAreUsed: String?
        /// Conteúdo em HTML.
        let trackRecord: String?
        /// Conteúdo em HTML.
        let trustedAndReliable: String?
        let countries: Countries?
        let type: String?
    }

    struct Organization: Decodable, Sendable {
        let id: Int?
        let name: String?
        let ein: String?
        let addressLine1: String?
        let addressLine2: String?
        let city: String?
        let state: String?
        let postal: String?
        let iso3166CountryCode: String?
        let url: String?
        let logoUrl: String?
        let mission: String?
        let totalProjects: Int?
        let activeProjects: Int?
        let themes: Themes?
        let countries: Countries?
        let country: String?
    }

    struct Themes: Decodable, Sendable {
        let theme: [Theme]?
    }

    struct Theme: Decodable, Sendable {
        let id: String?
        let name: String?
    }

    struct Countries: Decodable, Sendable {
        let country: [Country]?
    }

    struct Country: Decodable, Sendable {
        let name: String?
        let iso3166CountryCode: String?
    }

    struct DonationOptions: Decodable, Sendable {
        let donationOption: [DonationOption]?
    }

    struct DonationOption: Decodable, Sendable {
        let amount: Int?
        let description: String?
    }

    struct Videos: Decodable, Sendable {
        let video: [Video]?
    }

    struct Video: Decodable, Sendable {
        let url: String?
    }

    struct Image: Decodable, Sendable {
        let title: String?
        let imagelink: [ImageLink]?
        let id: Int?
    }

    struct ImageLink: Decodable, Sendable {
        let url: String?
        let size: String?
    }
}

