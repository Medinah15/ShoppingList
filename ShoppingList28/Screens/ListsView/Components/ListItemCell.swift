//
//  ListItemCell.swift
//  ShoppingList28
//
//  Created by Medina Huseynova on 15.10.25.
//
import SwiftUI

struct ListItemCell: View {
    let item: ListItem
    
    var body: some View {
        HStack(spacing: 12) {
            CategoryIconCell(
                imageName: item.iconName,
                isSelected: true,
                selectionColor: item.color
            )
            .frame(width: 48, height: 48)
            
            Text(item.title)
                .font(.medium20)
                .foregroundStyle(.slTextForegroundSecondary)
                .lineLimit(1)
                .layoutPriority(1)
            
            Spacer(minLength: 8)
            counterView
        }
        .padding(.horizontal, 16)
        .frame(height: 84)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(.slTileBackground)
        )
    }
    
    private var counterView: some View {
        HStack(spacing: 2) {
            Text("\(item.completed)")
                .font(.regular17)
                .monospacedDigit()
                .foregroundStyle(.slTextForegroundSecondary)
            
            Text("/")
                .font(.regular17)
                .foregroundStyle(.slTextForegroundSecondary)
            
            Text("\(item.total)")
                .font(.medium17)
                .monospacedDigit() 
                .foregroundStyle(.slTextForegroundSecondary)
        }
        .frame(minWidth: 68, alignment: .trailing)
    }
}

#Preview("Lists • Light") {
    ZStack {
        Color.slBackground.ignoresSafeArea()
        VStack(spacing: 12) {
            ForEach(ListItem.mockList) { item in
                ListItemCell(item: item)
            }
        }
        .padding()
    }
    .preferredColorScheme(.light)
}

#Preview("Lists • Dark") {
    ZStack {
        Color.slBackground.ignoresSafeArea()
        VStack(spacing: 12) {
            ForEach(ListItem.mockList) { item in
                ListItemCell(item: item)
            }
        }
        .padding()
    }
    .preferredColorScheme(.dark)
}
