import Foundation
import Observation

@Observable
final class ShoppingListViewObserved {
    var searchText = ""
    private let items: [ShoppingItem]
    
    var filteredItems: [ShoppingItem] {
        guard !searchText.isEmpty else { return items }

        return items.filter { item in
            item.name.localizedStandardContains(searchText)
        }
    }

    init(items: [ShoppingItem]) {
        self.items = items
    }
    
    // MARK: - Actions

    func handleAddItem() {
        print("Добавить товар")
    }

    func handleMenu() {
        print("Открыть меню")
    }

    func handleEditItem(_ item: ShoppingItem) {
        print("Редактировать товар: \(item.name)")
    }

    func handleDeleteItem(_ item: ShoppingItem) {
        print("Удалить товар: \(item.name)")
    }
}
