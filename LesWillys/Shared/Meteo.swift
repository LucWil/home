import Foundation

// La météo du jour (Open-Meteo, Chaumont-Gistoux), partagée par l'app et le widget « Aujourd'hui ».
// L'app télécharge la prévision et la garde dans les réglages du groupe (« meteo.cache »).

struct JourMeteo: Identifiable, Hashable {
    let date: String
    let tmin: Double, tmax: Double
    let code: Int
    let pluieProba: Double, pluieMm: Double, vent: Double
    var id: String { date }

    var icone: String {
        switch code {
        case 0: "☀️"
        case 1...2: "🌤️"
        case 3: "☁️"
        case 4...48: "🌫️"
        case 49...67, 80...82: "🌧️"
        case 68...77, 85...86: "❄️"
        default: "⛈️"
        }
    }
    /// En deux ou trois mots, comme la tâche du matin de l'app web.
    var resume: String {
        if code >= 95 { return "orages" }
        if (71...77).contains(code) || (85...86).contains(code) { return "neige" }
        if pluieMm >= 5 { return "pluie soutenue" }
        if pluieProba >= 50 { return "pluie" }
        if code <= 1 { return "ensoleillé" }
        if code <= 3 { return "nuageux" }
        return "couvert"
    }
    /// Comment habiller les petites (mêmes règles que l'app web).
    var tenue: (petites: String, extra: String) {
        var t: [String] = []
        t.append(tmax <= 5 ? "manteau chaud, bonnet et gants" : tmax <= 12 ? "manteau et écharpe" : tmax <= 18 ? "une veste" : tmax >= 25 ? "t-shirt, casquette et crème solaire" : "un gilet suffit")
        if pluieProba >= 50 || pluieMm >= 2 { t.append("bottes et K-way") }
        if vent >= 50 { t.append("capuche plutôt que parapluie") }
        return (t.joined(separator: ", "), tmin <= 0 ? "gel : gratter le pare-brise, rentrer les pots" : "")
    }
}

extension JourMeteo {
    private struct Reponse: Decodable {
        struct Daily: Decodable {
            let time: [String]
            let weather_code: [Int?]
            let temperature_2m_max: [Double?], temperature_2m_min: [Double?]
            let precipitation_probability_max: [Double?], precipitation_sum: [Double?], wind_speed_10m_max: [Double?]
        }
        let daily: Daily
    }


    static func lire(_ d: Data) -> [JourMeteo] {
        guard let r = try? JSONDecoder().decode(Reponse.self, from: d) else { return [] }
        let x = r.daily
        return x.time.indices.compactMap { i in
            guard i < x.temperature_2m_min.count, i < x.temperature_2m_max.count,
                  let mn = x.temperature_2m_min[i], let mx = x.temperature_2m_max[i] else { return nil }
            func v(_ l: [Double?]) -> Double { i < l.count ? (l[i] ?? 0) : 0 }
            return JourMeteo(date: x.time[i], tmin: mn, tmax: mx, code: i < x.weather_code.count ? (x.weather_code[i] ?? -1) : -1,
                             pluieProba: v(x.precipitation_probability_max), pluieMm: v(x.precipitation_sum), vent: v(x.wind_speed_10m_max))
        }
    }

    /// La dernière prévision gardée par l'app, pour aujourd'hui.
    static var aujourdhuiEnCache: JourMeteo? {
        Base.reglages.data(forKey: "meteo.cache").flatMap { lire($0).first { $0.date == Jour.aujourdhui } }
    }
}
