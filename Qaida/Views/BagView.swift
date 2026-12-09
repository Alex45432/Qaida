import SwiftUI
import SwiftData

/// Экран 2. «Мой мешок» — главный экран. Сценарий 1 начинается здесь.
struct BagView: View {
    @Environment(\.modelContext) private var modelContext
    // @Query читает вещи из SwiftData: после перезапуска они на месте.
    @Query(sort: \BagItem.addedAt, order: .reverse) private var items: [BagItem]
    @Query(sort: \DropOff.date, order: .reverse) private var history: [DropOff]

    @State private var isAddingItem = false   // показать окно «Добавить вещь»

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Text(bagSummary(items))
                        .font(.headline)
                    if !history.isEmpty {
                        Text("Сдано за всё время: \(history.reduce(0) { $0 + $1.itemsCount }) шт. · поездок: \(history.count)")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }

                if items.isEmpty {
                    ContentUnavailableView("Мешок пуст",
                                           systemImage: "bag",
                                           description: Text("Нажмите «Добавить», когда накопится бутылка, банка или коробка."))
                } else {
                    Section("В мешке") {
                        ForEach(items) { item in
                            NavigationLink {
                                ItemDetailView(item: item)
                            } label: {
                                BagRow(item: item)
                            }
                        }
                        .onDelete(perform: delete)
                    }
                }
            }
            .navigationTitle("Мой мешок")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        isAddingItem = true
                    } label: {
                        Label("Добавить", systemImage: "plus.circle.fill")
                            .labelStyle(.titleAndIcon)   // подпись видна: значок ⊕ без текста неочевиден (экспертная проверка, неделя 9)
                    }
                    .buttonStyle(.borderedProminent)
                    .accessibilityLabel("Добавить вещь в мешок")
                }
            }
            .sheet(isPresented: $isAddingItem) {
                AddItemView()
            }
        }
    }

    private func delete(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(items[index])
        }
    }
}

/// Строка списка: значок материала, название, количество, статус.
struct BagRow: View {
    let item: BagItem

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: item.material.symbol)
                .font(.title2)
                .foregroundStyle(item.material.color)
                .frame(width: 44, height: 44)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 2) {
                Text(item.name)
                    .font(.body)
                Text("\(item.material.title) · \(item.countText)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            // Смысл не только цветом: значок + текст для VoiceOver.
            Image(systemName: item.isPrepared ? "checkmark.circle.fill" : "exclamationmark.circle")
                .foregroundStyle(item.isPrepared ? .green : .orange)
                .accessibilityLabel(item.statusText)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    let container = try! ModelContainer(for: BagItem.self, DropOff.self,
                                        configurations: ModelConfiguration(isStoredInMemoryOnly: true))
    BagItem.samples.forEach { container.mainContext.insert($0) }
    return BagView()
        .modelContainer(container)
}
