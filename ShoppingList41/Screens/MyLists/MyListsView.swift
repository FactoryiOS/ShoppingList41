//
//  MyListsView.swift
//  ShoppingList41
//
//  Created by Vitaly Kashavkin on 19.12.2026.
//

import SwiftUI

/// Главный экран «Мои списки».
struct MyListsView: View {
    @State private var observed: MyListsViewObserved
    @AppStorage(AppTheme.storageKey) private var selectedTheme: AppTheme = .system

    init(lists: [ListItem] = ListItem.mockLists) {
        _observed = State(initialValue: MyListsViewObserved(lists: lists))
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(.slBackground)
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    headerView
                    
                    if observed.isEmpty {
                        EmptyStateView(type: .emptyLists)
                    } else {
                        listsView
                    }
                    
                    createListButton
                }
            }
            .toolbar(.hidden, for: .navigationBar)
        }
        .preferredColorScheme(selectedTheme.colorScheme)
    }
    
    // MARK: - Subviews
    
    private var headerView: some View {
        HStack {
            Text("Мои списки")
                .font(SLFonts.largeTitle)
                .fontWeight(.bold)
                .foregroundStyle(Color(.slPrimaryText))

            Spacer()

            themeMenu
        }
        .padding(.horizontal, 16)
        .padding(.top, 5)
    }
    
    private var themeMenu: some View {
        Menu {
            Menu {
                Picker("Тема", selection: $selectedTheme) {
                    ForEach(AppTheme.allCases, id: \.self) { theme in
                        Text(theme.title)
                            .tag(theme)
                    }
                }
                .pickerStyle(.inline)
            } label: {
                Label("Установить тему", systemImage: "circle.lefthalf.filled")
            }
        } label: {
            Image(systemName: "ellipsis.circle")
                .font(SLFonts.title2)
                .foregroundStyle(Color(.slPrimaryText))
                .frame(width: 44, height: 44)
                .contentShape(Rectangle())
        }
        .accessibilityLabel("Настройки")
    }

    private var listsView: some View {
        List {
            ForEach(observed.lists) { item in
                ListItemCell(item: item)
                    .listRowBackground(Color.clear)
                    .listRowSeparator(.hidden)
                    .listRowInsets(
                        EdgeInsets(
                            top: 6,
                            leading: 16,
                            bottom: 6,
                            trailing: 16
                        )
                    )
                    .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                        deleteSwipeButton(for: item)
                        duplicateSwipeButton(for: item)
                        editSwipeButton(for: item)
                    }
            }
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
        .contentMargins(.top, 25, for: .scrollContent)
    }
    
    private var createListButton: some View {
        SLButton(title: "Создать список") {
            observed.handleCreateList()
        }
        .padding(.horizontal, 16)
        .padding(.bottom, 20)
    }
    
    // MARK: - Swipe actions
    
    private func deleteSwipeButton(for item: ListItem) -> some View {
        Button(role: .destructive) {
            observed.handleDeleteList(item)
        } label: {
            Image(systemName: "trash")
        }
        .tint(Color(.slSystemRed))
    }
    
    private func duplicateSwipeButton(for item: ListItem) -> some View {
        Button {
            observed.handleDuplicateList(item)
        } label: {
            Image(systemName: "doc.on.doc")
        }
        .tint(Color(.slSystemOrange))
    }
    
    private func editSwipeButton(for item: ListItem) -> some View {
        Button {
            observed.handleEditList(item)
        } label: {
            Image(systemName: "square.and.pencil")
        }
        .tint(Color(.slSystemGrey))
    }
}

// MARK: - Preview

#Preview("EmptyLight") {
    MyListsView(lists: [])
        .preferredColorScheme(.light)
}

#Preview("EmptyDark") {
    MyListsView(lists: [])
        .preferredColorScheme(.dark)
}

#Preview("DataLight") {
    MyListsView(lists: ListItem.mockLists)
        .preferredColorScheme(.light)
}

#Preview("DataDark") {
    MyListsView(lists: ListItem.mockLists)
        .preferredColorScheme(.dark)
}
