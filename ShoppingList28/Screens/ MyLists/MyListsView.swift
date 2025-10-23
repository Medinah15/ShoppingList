//
//  MyListsView.swift
//  ShoppingList28
//
//  Created by Medina Huseynova on 18.10.25.
//
import SwiftUI

struct MyListsView: View {
    @State private var lists: [ListItem]
    @StateObject private var appState = AppState()
    @State private var isThemeMenuExpanded = false
    init(lists: [ListItem] = []) {
        _lists = State(initialValue: lists)
    }
    
    var body: some View {
        ZStack {
            Color.slBackground.ignoresSafeArea()
            
            if lists.isEmpty {
                emptyState
            } else {
                contentList
            }
        }
        .toolbar(.hidden, for: .navigationBar)
        .safeAreaInset(edge: .top, spacing: 0) {
            HStack {
                Text("Мои списки")
                    .font(.semibold28)
                    .foregroundStyle(.slTextForegroundMainInverted)
                Spacer()
                Menu {
                    Menu {
                        ForEach(AppState.Theme.allCases, id: \.self) { theme in
                            Button(action: {
                                appState.selectedTheme = theme
                                isThemeMenuExpanded = false
                            }) {
                                HStack {
                                    Text(theme.displayName)
                                    if appState.selectedTheme == theme {
                                        Image(systemName: "checkmark")
                                    }
                                }
                            }
                        }
                    } label: {
                        HStack {
                            Image(systemName: "moonphase.first.quarter.inverse")
                            Text("Установить тему")
                            Spacer()
                            Image(systemName: isThemeMenuExpanded ? "chevron.down" : "chevron.left")
                        }
                    }
                    .onTapGesture {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            isThemeMenuExpanded.toggle()
                        }
                    }
                    
                    Divider()
                    
                    // Сортировка по алфавиту
                    Button(action: {
                        // TODO: Реализовать сортировку по алфавиту
                    }) {
                        HStack {
                            Image(systemName: "arrow.up.arrow.down")
                            Text("Сортировать по алфавиту")
                        }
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
        .preferredColorScheme(.light)
}

#Preview("Empty • Dark") {
    MyListsView(lists: [])
        .preferredColorScheme(.dark)
}

#Preview("Data") {
    MyListsView(lists: ListItem.mockList)
        .preferredColorScheme(.light)
}

#Preview("Data • Dark") {
    MyListsView(lists: ListItem.mockList)
        .preferredColorScheme(.dark)
}
