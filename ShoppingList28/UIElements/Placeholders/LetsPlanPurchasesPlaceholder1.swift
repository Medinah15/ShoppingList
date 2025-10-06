//
//  LetsPlanPurchasesPlaceholder.swift
//  ShoppingList28
//
//  Created by Алексей Непряхин on 06.10.2025.
//

import SwiftUI

struct LetsPlanPurchasesPlaceholder1: View {
    var body: some View {
        VStack(alignment: .center) {
            Image("categoriesListEmpty")
                .resizable()
                .scaledToFit()
                .padding(EdgeInsets(top: 0, leading: 49, bottom: 28, trailing: 49))
            
            Text("Давайте спланируем покупки!")
                .font(.medium20)
            
            Text("Создайте свой первый список")
                .font(.regular17)
        }
    }
}

#Preview {
    LetsPlanPurchasesPlaceholder1()
}
