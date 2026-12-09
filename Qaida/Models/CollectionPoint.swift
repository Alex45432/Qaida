import Foundation

/// Пункт приёма вторсырья. Не храним в SwiftData: список пунктов — справочные данные
/// приложения (в будущей версии будут приходить с сервера), пользователь их не меняет.
struct CollectionPoint: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let address: String
    let hours: String
    let accepts: Set<Material>
    let distanceKm: Double

    /// Сколько материалов из мешка принимает пункт.
    func acceptedCount(of materials: Set<Material>) -> Int {
        accepts.intersection(materials).count
    }

    /// Можно ли сдать весь мешок здесь за одну поездку.
    func takesAll(_ materials: Set<Material>) -> Bool {
        materials.isSubset(of: accepts)
    }

    /// Учебные данные: названия и адреса придуманы для курса.
    static let samples: [CollectionPoint] = [
        CollectionPoint(name: "ЭкоДвор Сатпаева", address: "ул. Сатпаева, 90/20", hours: "Пн–Сб 10:00–19:00",
                        accepts: [.pet, .hdpe, .pp, .aluminum, .paper], distanceKm: 1.2),
        CollectionPoint(name: "Бокс в ТРЦ на Абая", address: "пр. Абая, 44, 1 этаж", hours: "Ежедневно 10:00–22:00",
                        accepts: [.battery, .pet, .aluminum], distanceKm: 2.4),
        CollectionPoint(name: "Пункт «Чистый квартал»", address: "мкр. Орбита-2, 14", hours: "Вт–Вс 09:00–18:00",
                        accepts: [.pet, .hdpe, .pp, .glass, .aluminum, .paper, .battery], distanceKm: 5.8),
        CollectionPoint(name: "Сетка у КазНУ", address: "пр. аль-Фараби, 71, у общежития №1", hours: "Круглосуточно",
                        accepts: [.pet], distanceKm: 0.6)
    ]
}
