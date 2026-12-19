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
    
    init(lists: [ListItem] = ListItem.mockLists) {
        _observed = State(initialValue: MyListsViewObserved(lists: lists))
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(.slBackground)
                    .ignoresSafeArea()
                
                if observed.isEmpty {
                    emptyStateView
                } else {
                    listsView
                }
            }
            .navigationTitle("Мои списки")
            .navigationBarTitleDisplayMode(.large)
        }
    }
    
    // MARK: - Subviews
    
    private var emptyStateView: some View {
        VStack(spacing: 0) {
            EmptyStateView(type: .emptyLists)
            createListButton
        }
    }
    
    private var listsView: some View {
        VStack(spacing: 0) {
            List {
                ForEach(observed.lists) { item in
                    ListItemCell(item: item)
                        .listRowBackground(Color.clear)
                        .listRowSeparator(.hidden)
                        .listRowInsets(
                            EdgeInsets(
                                top: 4,
                                leading: 16,
                                bottom: 4,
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
            
            createListButton
        }
    }
    
    private var createListButton: some View {
        SLButton(title: "Создать список") {
            observed.handleCreateList()
        }
        .padding(.horizontal, 16)
        .padding(.bottom, 8)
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
        .tint(Color(.slGreyButton))
    }
}

// MARK: - Preview

#Preview("Empty") {
    MyListsView(lists: [])
}

#Preview("Data") {
    MyListsView(lists: ListItem.mockLists)
}
