import SwiftUI
import SwiftData

/// Экран 4. «Добавить вещь» — сценарий 2 (ввод данных, неделя 11).
/// Мешок → «+» → название, вид, количество, «уже подготовлено» → «Добавить» → строка в мешке.
struct AddItemView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @State private var name = ""
    @State private var material: Material = .pet
    @State private var count = 1
    @State private var isPrepared = false

    /// Обязательное поле — название; пробелы не считаются.
    private var canSave: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Что добавляем") {
                    TextField("Например, бутылки от воды", text: $name)
                    Picker("Вид вторсырья", selection: $material) {
                        ForEach(Material.allCases) { material in
                            Label(material.title, systemImage: material.symbol).tag(material)
                        }
                    }
                }
                Section {
                    Text(material.markingHint)
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                } header: {
                    Text("Подсказка по маркировке")
                }
                Section {
                    Stepper("Количество: \(count)", value: $count, in: 1...50)
                    Toggle("Уже подготовлено (помыто, сжато)", isOn: $isPrepared)
                }
            }
            .navigationTitle("Новая вещь")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Отмена") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Добавить") { save() }
                        .disabled(!canSave)
                }
            }
        }
    }

    private func save() {
        let item = BagItem(name: name.trimmingCharacters(in: .whitespaces),
                           material: material,
                           count: count,
                           isPrepared: isPrepared)
        modelContext.insert(item)   // SwiftData сохранит запись автоматически
        dismiss()
    }
}

#Preview {
    AddItemView()
        .modelContainer(for: [BagItem.self, DropOff.self], inMemory: true)
}
