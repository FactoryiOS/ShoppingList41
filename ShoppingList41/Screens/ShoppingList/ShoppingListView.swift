import SwiftUI

struct ShoppingListView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var observed: ShoppingListViewObserved
    
    private let title: String
    
    init(title: String, items: [ShoppingItem]) {
        self.title = title
        _observed = State(
            initialValue: ShoppingListViewObserved(items: items)
        )
    }
    
    var body: some View {
        VStack(spacing: 0) {
            headerView
            searchBar
            itemsList
            addItemButton
        }
        .background(Color(.slBackground))
    }
    
    // MARK: - Subviews
    
    private var headerView: some View {
        HStack(spacing: 8) {
            Button {
                dismiss()
            } label: {
                Image(systemName: Constants.backIcon)
                    .frame(width: 44, height: 44)
            }
            
            Text(title)
                .font(SLFonts.headline)
                .lineLimit(1)
            
            Spacer()
            
            Button {
                observed.handleMenu()
            } label: {
                Image(systemName: Constants.menuIcon)
                    .font(.system(size: 20))
                    .frame(width: 44, height: 44)
            }
        }
        .foregroundStyle(Color(.slPrimaryText))
        .padding(.horizontal, 4)
    }
    
    private var searchBar: some View {
        HStack(spacing: 6) {
            Image(systemName: Constants.searchIcon)
                .foregroundStyle(Color(.slHint))
            
            TextField(Constants.searchPlaceholder, text: $observed.searchText)
                .font(SLFonts.body)
                .autocorrectionDisabled()
        }
        .padding(.horizontal, 8)
        .frame(height: 36)
        .background(
            Color(.systemGray5),
            in: RoundedRectangle(cornerRadius: 10)
        )
        .padding(.horizontal, 16)
        .padding(.bottom, 16)
    }
    
    private var itemsList: some View {
        List(observed.filteredItems) { item in
            ShoppingItemCell(item: item)
                .padding(.horizontal, 16)
                .overlay(alignment: .bottom) {
                    Rectangle()
                        .fill(Color(uiColor: .separator))
                        .frame(height: 1)
                }
                .listRowBackground(Color.clear)
                .listRowSeparator(.hidden)
                .listRowInsets(EdgeInsets())
                .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                    deleteSwipeButton(for: item)
                    editSwipeButton(for: item)
                }
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
    }
    
    private var addItemButton: some View {
        SLButton(title: Constants.addItemTitle) {
            observed.handleAddItem()
        }
        .padding(.horizontal, 16)
        .padding(.bottom, 20)
    }
    
    // MARK: - Swipe actions

    private func deleteSwipeButton(for item: ShoppingItem) -> some View {
        Button(role: .destructive) {
            observed.handleDeleteItem(item)
        } label: {
            Label(Constants.deleteTitle, systemImage: Constants.deleteIcon)
        }
        .labelStyle(.iconOnly)
        .tint(Color(.slSystemRed))
    }

    private func editSwipeButton(for item: ShoppingItem) -> some View {
        Button {
            observed.handleEditItem(item)
        } label: {
            Label(Constants.editTitle, systemImage: Constants.editIcon)
        }
        .labelStyle(.iconOnly)
        .tint(Color(.slSystemGrey))
    }
    
    // MARK: - Constants

    private enum Constants {
        static let searchPlaceholder = "Поиск"
        static let addItemTitle = "Добавить товар"
        static let deleteTitle = "Удалить"
        static let editTitle = "Редактировать"

        static let backIcon = "chevron.left"
        static let menuIcon = "ellipsis.circle"
        static let searchIcon = "magnifyingglass"
        static let deleteIcon = "trash"
        static let editIcon = "square.and.pencil"
    }
}

// MARK: - Preview

private extension ShoppingListView {
    static var mock: ShoppingListView {
        ShoppingListView(
            title: "Новый год",
            items: [
                ShoppingItem.mock,
                ShoppingItem(
                    name: "Яблоки",
                    quantity: 2,
                    unit: .kilogram
                ),
                ShoppingItem(
                    name: "Молоко",
                    quantity: 1,
                    unit: .piece,
                    isPurchased: true
                )
            ]
        )
    }
}

#Preview("Light") {
    ShoppingListView.mock
        .preferredColorScheme(.light)
}

#Preview("Dark") {
    ShoppingListView.mock
        .preferredColorScheme(.dark)
}
