//
//  ContentView.swift
//
//  Created by Булат Миннеханов on 22.07.2026.
//

import SwiftUI

struct MainView: View {
    @StateObject private var viewModel = MainViewModel()
    @State var isAddingItem: Bool = false
    @State var editingItem: ShoppingDetailItem?
    var body: some View {
        NavigationStack{
            List{
                ForEach(viewModel.items){ item in 
                    HStack{
                        if item.isBought == false {
                            HStack{
                                Text(item.name)
                                Text("\(item.quantity) шт.")
                            }
                            .foregroundStyle(.red)
                        } else {
                            HStack{
                                Text(item.name)
                                Text("\(item.quantity) шт.")
                            }
                            .foregroundStyle(.green)
                        }
                        Spacer()
                        Button {
                            viewModel.isBoughtStat(id: item.id, isBought: !item.isBought)
                        } label: {
                            if item.isBought == false {
                                Image(systemName: "xmark")
                                    .foregroundStyle(.red)
                            } else {
                                Image(systemName: "checkmark")
                                    .foregroundStyle(.green)
                            }
                        }
                    }
                    .swipeActions(edge: .leading) {
                            Button {
                                editingItem = item
                                viewModel.editQuantity = item.quantity
                            } label: {
                                Label("Изменить", systemImage: "pencil")
                            }
                            .tint(.blue)
                        }
                }
                .onDelete(perform: deleteItem)
            }
            .navigationTitle("Список покупок")
            .toolbar { 
                Button{
                    isAddingItem = true
                } label: {
                    Image(systemName: "plus")
                }
            }
            .alert("Добавить товар", isPresented: $isAddingItem) { 
                TextField("Наименование товара", text: $viewModel.newName)
                TextField("Количество", value: $viewModel.newQuantity, format: .number)
                    .keyboardType(.numberPad)
                Button("Отмена", role: .cancel) {
                    viewModel.newName = ""
                    viewModel.newQuantity = nil
                }
                Button {
                    viewModel.createShoppingItem()
                } label: {
                    Text("Добавить")
                }
                .disabled(viewModel.newName.isEmpty)
            }
            .alert("Редактировать количество", isPresented: Binding(
                get: { editingItem != nil },
                set: { if !$0 { editingItem = nil } }
            )) {
                TextField("Количество", value: $viewModel.editQuantity, format: .number)
                    .keyboardType(.numberPad)
                Button("Отмена", role: .cancel) {
                    viewModel.editQuantity = nil
                    editingItem = nil
                }
                Button("Сохранить") {
                    if let editingItem {
                        viewModel.updateQuantity(id: editingItem.id)
                    }
                    editingItem = nil
                }
            }
        }
    }
    private func deleteItem(at offsets: IndexSet) {
        for index in offsets {
            let item = viewModel.items[index]
            try? viewModel.deleteShoppingItem(id: item.id)
        }
    }
}

