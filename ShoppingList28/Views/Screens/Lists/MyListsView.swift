//
//  MyListsView.swift
//  ShoppingList28
//
//  Created by Medina Huseynova on 18.10.25.
//
// MyListsView.swift
import SwiftUI

struct MyListsView: View {
    @EnvironmentObject private var router: AppRouter
    @StateObject private var viewModel: MyListsViewModel
    @AppStorage("appTheme") private var appThemeRaw: String = AppTheme.system.rawValue
    private var appTheme: AppTheme {
        get { AppTheme(rawValue: appThemeRaw) ?? .system }
        set { appThemeRaw = newValue.rawValue }
    }
    
    init(lists: [ListItem] = []) {
        _viewModel = StateObject(wrappedValue: MyListsViewModel(lists: lists))
    }
    
    var body: some View {
        ZStack {
            Color.slBackground.ignoresSafeArea()
            if viewModel.lists.isEmpty { emptyState } else { contentList }
        }
        .onAppear {
            router.existingListTitles = viewModel.lists.map { $0.title }
            router.onListEditorSubmit = { newItem in
                viewModel.lists.append(newItem)
                router.existingListTitles = viewModel.lists.map { $0.title }
            }
            
            router.onListEditorUpdate = { id, newTitle, newColor, newIcon in
                if let idx = viewModel.lists.firstIndex(where: { $0.id == id }) {
                    let old = viewModel.lists[idx]
                    let updated = ListItem(
                        id: old.id,
                        title: newTitle,
                        color: newColor,
                        iconName: newIcon,
                        completed: old.completed,
                        total: old.total
                    )
                    viewModel.lists[idx] = updated
                    router.existingListTitles = viewModel.lists.map { $0.title }
                }
            }
        }
        .preferredColorScheme(appTheme.colorScheme)
        .tint(.slTurquoise)
        .toolbar(.hidden, for: .navigationBar)
        .safeAreaInset(edge: .top, spacing: 0) { topBar }
        .safeAreaInset(edge: .bottom) { bottomBar }
        .alert(
            "Удаление списка",
            isPresented: $viewModel.isShowingDeleteAlert,
            presenting: viewModel.pendingDeleteIndex
        ) { idx in
            Button("Отменить", role: .cancel) {}
            Button("Удалить", role: .destructive) {
                viewModel.deleteList(at: idx)
                router.existingListTitles = viewModel.lists.map { $0.title }
            }
        } message: { _ in
            Text("Вы действительно хотите удалить\n список?")
        }
    }
    
    private var topBar: some View {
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
                
                Button {
                    viewModel.sortAlphabetically()
                } label: {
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
    
    private var bottomBar: some View {
        BaseButton(title: "Создать список", isActive: true) {
            router.existingListTitles = viewModel.lists.map { $0.title }
            router.push(.listEditorCreate)
        }
        .padding(.horizontal, 16)
        .padding(.bottom, 20)
        .background(Color.slBackground)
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
            ForEach(viewModel.lists) { item in
                ListItemCell(item: item)
                    .contentShape(Rectangle())
                    .onTapGesture { router.push(.shoppingItems(item)) }
                    .listRowSeparator(.hidden)
                    .listRowBackground(Color.clear)
                    .listRowInsets(EdgeInsets(top: 0, leading: 16, bottom: 0, trailing: 16))
                    .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                        Button {
                            viewModel.requestDelete(for: item.id)
                        } label: {
                            Image("trash").tint(.slSystemRed)
                        }
                        
                        Button {
                            if let idx = viewModel.lists.firstIndex(where: { $0.id == item.id }) {
                                viewModel.duplicate(at: idx)
                                router.existingListTitles = viewModel.lists.map { $0.title }
                            }
                        } label: {
                            Image("plus.square.on.square")
                                .symbolRenderingMode(.palette)
                                .tint(.slSystemOrange)
                        }
                        
                        Button {
                            let titles = viewModel.lists
                                .map { $0.title }
                                .filter {
                                    $0.compare(item.title, options: [.caseInsensitive, .diacriticInsensitive]) != .orderedSame
                                }
                            router.existingListTitles = titles
                            router.push(.listEditorEdit(item))
                        } label: {
                            Image(systemName: "square.and.pencil")
                        }
                        .tint(.slSystemGrey)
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
