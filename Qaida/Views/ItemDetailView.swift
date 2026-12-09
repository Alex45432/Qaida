import SwiftUI
import SwiftData

/// Экран 3. Карточка вещи: как узнать маркировку и как подготовить к сдаче.
/// Сценарий 1: Мешок → карточка → «Я подготовил» → статус меняется.
struct ItemDetailView: View {
    @Bindable var item: BagItem

    var body: some View {
        List {
            Section {
                HStack(spacing: 16) {
                    Image(systemName: item.material.symbol)
                        .font(.largeTitle)
                        .foregroundStyle(item.material.color)
                        .accessibilityHidden(true)
                    VStack(alignment: .leading) {
                        Text(item.material.title).font(.headline)
                        Text(item.countText).foregroundStyle(.secondary)
                    }
                }
            }

            Section("Как узнать на упаковке") {
                Text(item.material.markingHint)
            }

            Section("Как подготовить") {
                ForEach(Array(item.material.preparationSteps.enumerated()), id: \.offset) { index, step in
                    Label(step, systemImage: "\(index + 1).circle")
                }
            }

            Section {
                // Состояние на экране: кнопка меняет надпись и цвет (неделя 10, @State → здесь @Bindable SwiftData).
                Button {
                    item.isPrepared.toggle()
                } label: {
                    Label(item.isPrepared ? "Подготовлено — готово к сдаче" : "Я подготовил(а)",
                          systemImage: item.isPrepared ? "checkmark.circle.fill" : "circle")
                        .frame(maxWidth: .infinity, minHeight: 44)
                }
                .tint(item.isPrepared ? .gray : .qaidaGreen)
                .buttonStyle(.borderedProminent)
            }
        }
        .navigationTitle(item.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        ItemDetailView(item: BagItem.samples[1])
    }
    .modelContainer(for: [BagItem.self, DropOff.self], inMemory: true)
}
