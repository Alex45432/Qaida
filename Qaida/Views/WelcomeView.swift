import SwiftUI

/// Экран 1. Приветствие: объясняет идею приложения одним предложением.
struct WelcomeView: View {
    let onStart: () -> Void

    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            Image(systemName: "bag.fill")
                .font(.system(size: 72))
                .foregroundStyle(Color.qaidaGreen)
                .accessibilityHidden(true)
            Text("Qaida")
                .font(.largeTitle.bold())
            Text("Копите вторсырьё дома, а мы подскажем, как его подготовить и куда сдать всё за одну поездку.")
                .font(.title3)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            Spacer()
            Button("Начать", action: onStart)
                .font(.headline)
                .frame(maxWidth: .infinity, minHeight: 50)
                .background(Color.qaidaGreen, in: RoundedRectangle(cornerRadius: 14))
                .foregroundStyle(.white)
                .padding(.horizontal)
        }
        .padding(.bottom, 32)
    }
}

#Preview {
    WelcomeView { }
}
