//
//  MyListsView+Observed.swift
//  ShoppingList41
//
//  Created by Vitaly Kashavkin on 19.12.2026.
//

import Foundation
import Observation

/// Логика экрана «Мои списки» (аналог ViewModel по конвенции проекта — Observed).
@MainActor
@Observable
final class MyListsViewObserved {
    var lists: [ListItem]
    
    var isEmpty: Bool {
        lists.isEmpty
    }
    
    init(lists: [ListItem] = ListItem.mockLists) {
        self.lists = lists
    }
    
    // MARK: - Actions
    
    func handleCreateList() {
        print("Create list tapped")
    }
    
    func handleEditList(_ item: ListItem) {
        print("Edit list: \(item.title)")
    }
    
    func handleDuplicateList(_ item: ListItem) {
        print("Duplicate list: \(item.title)")
    }
    
    func handleDeleteList(_ item: ListItem) {
        print("Delete list: \(item.title)")
        lists.removeAll { $0.id == item.id }
    }
}
