import SwiftUI
import SwiftData
import MapKit

/// Экран 6. Карточка пункта: что из мешка примут, часы, маршрут и «Я сдал».
struct PointDetailView: View {
    let point: CollectionPoint

    @Environment(\.modelContext) private var modelContext
    @Query private var items: [BagItem]
    @State private var showDoneAlert = false
    @State private var lastDropped = 0

    /// Вещи из мешка, которые этот пункт принимает.
    private var acceptedItems: [BagItem] {
        items.filter { point.accepts.contains($0.material) }
    }

    var body: some View {
        List {
            Section {
                Label(point.address, systemImage: "mappin")
                Label(point.hours, systemImage: "clock")
                Button {
                    openInMaps()
                } label: {
                    Label("Построить маршрут", systemImage: "arrow.triangle.turn.up.right.diamond")
                }
            }

            Section("Из вашего мешка") {
                if items.isEmpty {
                    Text("Мешок пуст").foregroundStyle(.secondary)
                }
                ForEach(items) { item in
                    let ok = point.accepts.contains(item.material)
                    HStack {
                        Image(systemName: ok ? "checkmark.circle.fill" : "xmark.circle")
                            .foregroundStyle(ok ? .green : .red)
                            .accessibilityHidden(true)
                        Text(item.name)
                        Spacer()
                        Text(ok ? "примут" : "не примут")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
            }

            Section {
                Button("Я сдал(а) здесь") {
                    dropOff()
                }
                .disabled(acceptedItems.isEmpty)
                .frame(maxWidth: .infinity, minHeight: 44)
            } footer: {
                Text("Вещи, которые здесь принимают, уйдут из мешка в историю сдач.")
            }
        }
        .navigationTitle(point.name)
        .navigationBarTitleDisplayMode(.inline)
        .alert("Спасибо! Сдано вещей: \(lastDropped) шт.", isPresented: $showDoneAlert) {
            Button("Ок", role: .cancel) { }
        }
    }

    private func dropOff() {
        let total = acceptedItems.reduce(0) { $0 + $1.count }
        modelContext.insert(DropOff(pointName: point.name, itemsCount: total))
        lastDropped = total
        showDoneAlert = true
        acceptedItems.forEach { modelContext.delete($0) }
    }

    private func openInMaps() {
        let query = "Алматы, \(point.address)".addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        if let url = URL(string: "http://maps.apple.com/?q=\(query)") {
            UIApplication.shared.open(url)
        }
    }
}

#Preview {
    NavigationStack {
        PointDetailView(point: CollectionPoint.samples[0])
    }
    .modelContainer(for: [BagItem.self, DropOff.self], inMemory: true)
}
