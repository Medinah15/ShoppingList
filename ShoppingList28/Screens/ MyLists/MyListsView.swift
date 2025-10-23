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

    init(lists: [ListItem] = []) {
        _lists = State(initialValue: lists)
    }

    var body: some View {
        ZStack {
            Color.slBackground.ignoresSafeArea()

            if lists.isEmpty { emptyState } else { contentList }
        }
        .preferredColorScheme(appTheme.colorScheme)   
        .toolbar(.hidden, for: .navigationBar)
        .safeAreaInset(edge: .top, spacing: 0) {
            HStack {
                Text("Мои списки")
                    .font(.semibold28)
                    .foregroundStyle(.slTextForegroundMainInverted)
                Spacer()

                // Контекстное меню
                Menu {
                    Menu {
                        Picker("Тема", selection: $appThemeRaw) {
                            ForEach(AppTheme.allCases) { theme in
                                Text(theme.title).tag(theme.rawValue)    // ВАЖНО: tag = rawValue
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
                // TODO: Навигация на экран создания списка (ListCreationView)
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 20)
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
                            // TODO: Навигация на экран редактирования списка (ListEditView)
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
}

#Preview("Empty") {
    MyListsView(lists: [])
        
}

#Preview("Data") {
    MyListsView(lists: ListItem.mockList)
        
}
