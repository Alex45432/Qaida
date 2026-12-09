//
//  QaidaApp.swift
//  Qaida — «мешок вторсырья»: копи дома, сдавай за одну поездку.
//  Автор: Ластовенко Александр, ИС 242 (3). Курс «Разработка мобильных приложений».
//

import SwiftUI
import SwiftData

@main
struct QaidaApp: App {
    // Показываем приветствие только при первом запуске.
    @AppStorage("didSeeWelcome") private var didSeeWelcome = false

    var body: some Scene {
        WindowGroup {
            if didSeeWelcome {
                RootView()
            } else {
                WelcomeView {
                    didSeeWelcome = true
                }
            }
        }
        // SwiftData: вещи в мешке и история сдач сохраняются между запусками.
        .modelContainer(for: [BagItem.self, DropOff.self])
    }
}

/// Две вкладки: «Мешок» (главный экран) и «Куда сдать».
struct RootView: View {
    var body: some View {
        TabView {
            BagView()
                .tabItem { Label("Мешок", systemImage: "bag") }
            PointsView()
                .tabItem { Label("Куда сдать", systemImage: "mappin.and.ellipse") }
        }
        .tint(.qaidaGreen)
    }
}

extension Color {
    // Было #1C8C5C (контраст с белым 4.2:1) → стало #167A4F (5.3:1), проверка доступности, неделя 13.
    static let qaidaGreen = Color(red: 0.086, green: 0.478, blue: 0.31)
    // Тёмно-оранжевый для текста: системный .orange на белом даёт 2.2:1, этот — 5.4:1.
    static let qaidaOrangeText = Color(red: 0.65, green: 0.325, blue: 0.0)
}
