import Foundation
import SwiftData

/// Одна позиция в «мешке» пользователя: что он накопил дома.
/// @Model — класс SwiftData: хранится в базе и сохраняется между запусками (неделя 12).
@Model
final class BagItem {
    var name: String          // «Бутылки от воды»
    var material: Material    // вид вторсырья
    var count: Int            // сколько штук
    var isPrepared: Bool      // помыто/сжато — готово к сдаче
    var addedAt: Date         // когда добавили

    init(name: String, material: Material, count: Int = 1, isPrepared: Bool = false, addedAt: Date = .now) {
        self.name = name
        self.material = material
        self.count = count
        self.isPrepared = isPrepared
        self.addedAt = addedAt
    }
}

extension BagItem {
    /// «3 шт.» — для строки списка.
    var countText: String { "\(count) шт." }

    /// Подпись статуса под названием.
    var statusText: String { isPrepared ? "Готово к сдаче" : "Нужно подготовить" }

    /// Учебные записи для превью и первого запуска.
    static var samples: [BagItem] {
        [
            BagItem(name: "Бутылки от воды 1,5 л", material: .pet, count: 6, isPrepared: true),
            BagItem(name: "Банки из-под газировки", material: .aluminum, count: 4),
            BagItem(name: "Коробки от доставки Arbuz", material: .paper, count: 2, isPrepared: true),
            BagItem(name: "Батарейки из пульта и мыши", material: .battery, count: 3)
        ]
    }
}

/// Запись истории: пользователь сдал мешок в пункт приёма.
@Model
final class DropOff {
    var pointName: String
    var itemsCount: Int
    var date: Date

    init(pointName: String, itemsCount: Int, date: Date = .now) {
        self.pointName = pointName
        self.itemsCount = itemsCount
        self.date = date
    }
}

/// Функция из Swift-7: сводка по мешку для заголовка главного экрана.
func bagSummary(_ items: [BagItem]) -> String {
    guard !items.isEmpty else { return "Мешок пуст — добавьте первую вещь" }
    let ready = items.filter { $0.isPrepared }.count
    return "Готово к сдаче: \(ready) из \(items.count)"
}
