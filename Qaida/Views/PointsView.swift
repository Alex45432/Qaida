import SwiftUI
import SwiftData

/// Экран 5. «Куда сдать»: пункты, отсортированные по тому, сколько из мешка они примут.
/// Главное отличие Qaida: ищем не «ближайший пункт», а пункт, где можно сдать ВСЁ за одну поездку.
struct PointsView: View {
    @Query private var items: [BagItem]
    @State private var onlyTakesAll = false   // фильтр «Принимают весь мешок»

    private var bagMaterials: Set<Material> {
        Set(items.map(\.material))
    }

    /// Замыкания из Swift-8: filter + sorted.
    private var points: [CollectionPoint] {
        CollectionPoint.samples
            .filter { !onlyTakesAll || $0.takesAll(bagMaterials) }
            .sorted { first, second in
                let a = first.acceptedCount(of: bagMaterials)
                let b = second.acceptedCount(of: bagMaterials)
                return a == b ? first.distanceKm < second.distanceKm : a > b
            }
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Toggle("Только где примут весь мешок", isOn: $onlyTakesAll)
                }
                if points.isEmpty {
                    ContentUnavailableView("Нет пункта для всего мешка",
                                           systemImage: "mappin.slash",
                                           description: Text("Выключите фильтр — покажем, где сдать большую часть."))
                }
                ForEach(points) { point in
                    NavigationLink(value: point) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(point.name).font(.headline)
                            Text("\(point.address) · \(point.distanceKm, specifier: "%.1f") км")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                            if !bagMaterials.isEmpty {
                                Text("Примет \(point.acceptedCount(of: bagMaterials)) из \(bagMaterials.count) видов из мешка")
                                    .font(.subheadline.bold())
                                    .foregroundStyle(point.takesAll(bagMaterials) ? Color.qaidaGreen : Color.qaidaOrangeText)
                            }
                        }
                        .padding(.vertical, 4)
                    }
                }
            }
            .navigationTitle("Куда сдать")
            .navigationDestination(for: CollectionPoint.self) { point in
                PointDetailView(point: point)
            }
        }
    }
}

#Preview {
    let container = try! ModelContainer(for: BagItem.self, DropOff.self,
                                        configurations: ModelConfiguration(isStoredInMemoryOnly: true))
    BagItem.samples.forEach { container.mainContext.insert($0) }
    return PointsView()
        .modelContainer(container)
}
