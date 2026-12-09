# Qaida — мешок вторсырья

Учебный проект, курс «Разработка мобильных приложений» (RMP B01), Ластовенко Александр, ИС 242 (3).

## Как открыть на Mac
1. Xcode → File → New → Project → iOS → App. Product Name: **Qaida**, Interface: **SwiftUI**, Storage: **None**.
2. Удалите созданные `ContentView.swift` и `QaidaApp.swift`.
3. Перетащите в проект папку `Qaida/` (файлы `QaidaApp.swift`, `Models/`, `Views/`), отметьте «Copy items if needed».
4. Минимальная версия iOS — 17.0 (нужна для SwiftData и `ContentUnavailableView`).
5. Запуск: ⌘R, симулятор iPhone 15/16.

## Без Mac
На iPad: Swift Playgrounds → новый проект «App» → создайте файлы с теми же именами и вставьте код.
SwiftData в Playgrounds может не работать — тогда в `QaidaApp.swift` уберите `.modelContainer(...)`,
а в экранах замените `@Query` на `@State private var items = BagItem.samples`.

## Структура
| Файл | Что внутри |
|---|---|
| `QaidaApp.swift` | точка входа, контейнер SwiftData, вкладки |
| `Models/Material.swift` | `enum Material` — виды вторсырья, маркировки, шаги подготовки |
| `Models/BagItem.swift` | `@Model BagItem` (вещь в мешке), `@Model DropOff` (история сдач), `bagSummary()` |
| `Models/CollectionPoint.swift` | `struct CollectionPoint` — пункты приёма (учебные данные) |
| `Views/WelcomeView.swift` | экран 1 — приветствие |
| `Views/BagView.swift` | экран 2 — «Мой мешок» (главный) |
| `Views/ItemDetailView.swift` | экран 3 — карточка вещи, подготовка |
| `Views/AddItemView.swift` | экран 4 — добавить вещь (форма) |
| `Views/PointsView.swift` | экран 5 — «Куда сдать» |
| `Views/PointDetailView.swift` | экран 6 — карточка пункта, «Я сдал» |

Пункты приёма и их адреса придуманы для учебных целей.
