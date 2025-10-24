//
//  MyListsView.swift
//  ShoppingList28
//
//  Created by Medina Huseynova on 18.10.25.
//
import SwiftUI

struct MyListsView: View {
    @State private var lists: [ListItem]
    @AppStorage("appTheme") private var appThemeRaw: String = AppTheme.system.rawValue
    private var appTheme: AppTheme {
        get { AppTheme(rawValue: appThemeRaw) ?? .system }
        set { appThemeRaw = newValue.rawValue }
    }
    
    @State private var pendingDeleteIndex: Int? = nil
       @State private var isShowingDeleteAlert = false

    init(lists: [ListItem] = []) {
        _lists = State(initialValue: lists)
    }
    
    var body: some View {
        ZStack {
            Color.slBackground.ignoresSafeArea()
            if lists.isEmpty { emptyState } else { contentList }
        }
        .preferredColorScheme(appTheme.colorScheme)
        .tint(.slTurquoise)
        .toolbar(.hidden, for: .navigationBar)
        .safeAreaInset(edge: .top, spacing: 0) {
            HStack {
                Text("Мои списки")
                    .font(.semibold28)
                    .foregroundStyle(.slTextForegroundMainInverted)
                Spacer()
                
                Menu {
                    Menu {
                        Picker("Тема", selection: $appThemeRaw) {
                            ForEach(AppTheme.allCases) { theme in
                                Text(theme.title).tag(theme.rawValue)   
                            }
                        }
                    } label: {
                        Label("Установить тему", systemImage: "circle.righthalf.filled")
                    }
                    .foregroundStyle(.slTextForegroundMainInverted)
                    
                    Button { /* сортировка */ } label: {
                        Label("Сортировать по Алфавиту", systemImage: "arrow.up.arrow.down")
                    }
                } label: {
                    Image(systemName: "ellipsis.circle")
                        .font(.system(size: 24))
                        .foregroundStyle(.slTextForegroundMainInverted)
                }
            }
            .padding(.top, 5)
            .padding(.leading, 16)
            .padding(.trailing, 28)
            .background(Color.slBackground)
        }
        .safeAreaInset(edge: .bottom) {
            BaseButton(title: "Создать список", isActive: true) {
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 20)
        }
        
        .alert("Удаление списка", isPresented: $isShowingDeleteAlert, presenting: pendingDeleteIndex) { idx in
                    Button("Отменить", role: .cancel) {}
                    Button("Удалить", role: .destructive) {
                        deleteList(at: idx)
                    }
                } message: { _ in
                    Text("Вы действительно хотите удалить\n список?")
                }
            }
    
    private var emptyState: some View {
        GeometryReader { proxy in
            VStack {
                Spacer(minLength: 0)
                
                MyListsEmptyPlaceholder()
                    .frame(maxWidth: min(proxy.size.width * 0.9, 360))
                    .padding(.horizontal, 16)
                
                Spacer(minLength: 150)
            }
            .frame(width: proxy.size.width, height: proxy.size.height, alignment: .center)
        }
    }
    
    private var contentList: some View {
        List {
            ForEach(lists) { item in
                ListItemCell(item: item)
                    .listRowSeparator(.hidden)
                    .listRowBackground(Color.clear)
                    .listRowInsets(EdgeInsets(top: 0, leading: 16, bottom: 0, trailing: 16))
                
                    .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                        Button(role: .destructive) {
                            if let idx = lists.firstIndex(where: { $0.id == item.id }) {
                                                            pendingDeleteIndex = idx          // только запоминаем
                                                            isShowingDeleteAlert = true        // показываем alert
                                                        }
                        } label: {
                            Image("trash")
                                .tint(.slSystemRed)
                        }
                        
                        Button {
                        } label: {
                            Image("plus.square.on.square")
                                .symbolRenderingMode(.palette)
                                .tint(.slSystemOrange)
                        }
                        
                        Button {
                        } label: {
                            Image(systemName: "square.and.pencil")
                        }
                        .tint(. slSystemGrey)
                    }
            }
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
        .listRowSpacing(12)
        .padding(.top, 25)
    }
    
    private func deleteList(at index: Int) {
        guard lists.indices.contains(index) else { return }
        lists.remove(at: index)
    }

}

#Preview("Empty") {
    MyListsView(lists: [])
    
}

#Preview("Data") {
    MyListsView(lists: ListItem.mockList)
    
}
