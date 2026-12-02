import Foundation

// Les données publiques « Près de chez nous » (donnees/agenda.json), partagées par l'app et le widget « Aujourd'hui ».
// L'app les télécharge et en garde une copie dans les réglages du groupe (« coin.cache ») ; le widget lit cette copie.

struct ActiviteCoin: Codable, Identifiable, Hashable {
    var id: String
    var titre: String
    var debut: String
    var fin: String?
    var heure: String?
    var commune: String?
    var lieu: String?
    var zone: String?
    var cat: String?
    var resume: String?
    var prix: String?
    var enfants: Bool?
    var lien: String?
    var source: String?

    var finReelle: String { (fin ?? "").isEmpty || (fin ?? "") < debut ? debut : fin! }
    var estNoel: Bool { cat == "marche" && titre.range(of: "Noël", options: [.caseInsensitive, .diacriticInsensitive]) != nil }
    var icone: String {
        switch cat {
        case "marche": "basket"
        case "brocante": "chair.lounge"
        case "fete": "party.popper"
        case "concert": "music.note"
        case "spectacle": "theatermasks"
        case "expo": "photo.artframe"
        case "enfants": "teddybear"
        case "sport", "nature": "figure.walk"
        case "gastronomie": "wineglass"
        case "atelier": "scissors"
        default: "mappin"
        }
    }
}

struct BonPlan: Codable, Identifiable, Hashable {
    var id: String
    var titre: String
    var enseigne: String?
    var cat: String?
    var remise: String?
    var prix: String?
    var prixAvant: String?
    var du: String?
    var au: String?
    var lien: String?
    var source: String?
    var resume: String?
    var pourQui: String?
}

struct MarcheHebdo: Codable, Hashable {
    var commune: String
    var jours: [Int]           // lundi = 1 … dimanche = 7
    var jour: String
    var heure: String
    var lieu: String
    var note: String?
    var source: String?
    var lien: String?
    var voisine: Bool?

    /// Dans combien de jours (0 = aujourd'hui).
    /// Un marché fini aujourd'hui compte pour sa prochaine fois.
    var dans: Int {
        let auj = (Calendar.current.component(.weekday, from: .now) + 5) % 7 + 1
        return jours.map { j -> Int in let x = (j - auj + 7) % 7; return x == 0 && fini ? 7 : x }.min() ?? 9
    }

    /// Les heures lues dans le texte (« 8 h – 13 h », « 14 h – 18 h (19 h de mai à septembre) »), en minutes.
    var heures: (deb: Int, fin: Int)? {
        let motif = #/(\d{1,2}) ?h ?(\d{2})?\s*[–-]\s*(\d{1,2}) ?h ?(\d{2})?/#
        guard let m = heure.firstMatch(of: motif) else { return nil }
        var deb = Int(m.1)! * 60 + (m.2.flatMap { Int($0) } ?? 0)
        var fin = Int(m.3)! * 60 + (m.4.flatMap { Int($0) } ?? 0)
        let ete = #/\((?:dès )?(\d{1,2}) ?h ?(\d{2})? de mai à septembre\)/#
        let mois = Calendar.current.component(.month, from: .now)
        if let e = heure.firstMatch(of: ete), (5...9).contains(mois) {
            let v = Int(e.1)! * 60 + (e.2.flatMap { Int($0) } ?? 0)
            if v < deb { deb = v } else { fin = v }
        }
        return (deb, fin)
    }
    private static var maintenant: Int { let c = Calendar.current.dateComponents([.hour, .minute], from: .now); return (c.hour ?? 0) * 60 + (c.minute ?? 0) }
    var fini: Bool { heures.map { Self.maintenant >= $0.fin } ?? false }
    /// « 14 h – 19 h · en ce moment »
    var horaireDuJour: String {
        guard let h = heures else { return heure }
        func t(_ x: Int) -> String { "\(x / 60) h" + (x % 60 > 0 ? String(format: "%02d", x % 60) : "") }
        let n = Self.maintenant
        return "\(t(h.deb)) – \(t(h.fin))" + (n >= h.deb && n < h.fin ? " · en ce moment" : "")
    }
}

struct PharmacieGarde: Codable, Hashable {
    var zone: String?
    var commune: String?
    var nom: String
    var adresse: String?
    var tel: String?
    var du: String?
    var au: String?
    var source: String?
    var lien: String?
}

struct DonneesCoin: Codable {
    var maj: String
    var agenda: [ActiviteCoin]
    var bonsplans: [BonPlan]
    var marches: [MarcheHebdo]
    var pharmacies: [PharmacieGarde]
}

extension DonneesCoin {
    /// La dernière copie téléchargée par l'app.
    static var enCache: DonneesCoin? { Base.reglages.data(forKey: "coin.cache").flatMap { try? JSONDecoder().decode(DonneesCoin.self, from: $0) } }
    /// Les marchés d'aujourd'hui pas encore finis, ceux de nos communes d'abord.
    var marchesDuJour: [MarcheHebdo] {
        let j = (Calendar.current.component(.weekday, from: .now) + 5) % 7 + 1
        return marches.filter { $0.jours.contains(j) && !$0.fini }.sorted { ($0.voisine == true ? 1 : 0) < ($1.voisine == true ? 1 : 0) }
    }
}
