import SwiftUI

/// Вид вторсырья. Фиксированный набор вариантов — поэтому перечисление, а не строки.
enum Material: String, CaseIterable, Codable, Identifiable {
    case pet        // 1 PET — бутылки от воды и напитков
    case hdpe       // 2 HDPE — флаконы от шампуня, бытовой химии
    case pp         // 5 PP — крышки, стаканчики от йогурта
    case glass      // стеклянные бутылки и банки
    case aluminum   // алюминиевые банки
    case paper      // бумага и картон
    case battery    // батарейки

    var id: String { rawValue }

    /// Название для экрана.
    var title: String {
        switch self {
        case .pet: "Пластик 1 PET"
        case .hdpe: "Пластик 2 HDPE"
        case .pp: "Пластик 5 PP"
        case .glass: "Стекло"
        case .aluminum: "Алюминий"
        case .paper: "Бумага и картон"
        case .battery: "Батарейки"
        }
    }

    /// Как выглядит маркировка на упаковке — подсказка тем, кто путается в значках.
    var markingHint: String {
        switch self {
        case .pet: "Треугольник из стрелок с цифрой 1 или надпись PET/PETE"
        case .hdpe: "Треугольник с цифрой 2 или надпись HDPE/PE-HD"
        case .pp: "Треугольник с цифрой 5 или надпись PP"
        case .glass: "Знак GL 70–74 или просто стеклянная тара"
        case .aluminum: "Знак ALU 41 или банка из-под напитка"
        case .paper: "Знак PAP 20–22"
        case .battery: "Любые пальчиковые, мизинчиковые, «таблетки»"
        }
    }

    /// Три шага подготовки перед сдачей.
    var preparationSteps: [String] {
        switch self {
        case .pet: ["Слейте остатки и ополосните", "Снимите крышку — её сдают отдельно как 5 PP", "Сомните бутылку, чтобы занимала меньше места"]
        case .hdpe: ["Промойте флакон от остатков средства", "Снимите дозатор, если он есть", "Сложите флаконы в один пакет"]
        case .pp: ["Ополосните от еды", "Снимите фольгу и бумажные наклейки", "Вложите стаканчики друг в друга"]
        case .glass: ["Ополосните банку или бутылку", "Снимите металлические крышки", "Не кладите разбитое стекло вместе с целым"]
        case .aluminum: ["Ополосните банку", "Сплющите её ногой", "Не смешивайте с консервными (жестяными) банками"]
        case .paper: ["Уберите скотч и пластиковые окошки", "Сложите коробки плоско", "Жирная и мокрая бумага не принимается"]
        case .battery: ["Заклейте контакты скотчем", "Храните в сухой коробке, не в мешке с пластиком", "Сдавайте только в специальный бокс"]
        }
    }

    /// Значок SF Symbols.
    var symbol: String {
        switch self {
        case .pet: "waterbottle"
        case .hdpe: "drop"
        case .pp: "cup.and.saucer"
        case .glass: "wineglass"
        case .aluminum: "cylinder"
        case .paper: "shippingbox"
        case .battery: "battery.50"
        }
    }

    var color: Color {
        switch self {
        case .pet, .hdpe, .pp: .blue
        case .glass: .teal
        case .aluminum: .gray
        case .paper: .brown
        case .battery: .orange
        }
    }
}
