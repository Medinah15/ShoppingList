//
//  OnboardingView.swift
//  ShoppingList28
//
//  Created by Дионисий Коневиченко on 12.10.2025.
//
import SwiftUI

struct OnboardingView: View {
    
    @Binding var isOnboardingCompleted: Bool
    
    var body: some View {
        VStack(alignment: .center) {
            VStack(alignment: .center) {
                Text("Добро пожаловать!")
                    .font(.regular34)
                    .foregroundStyle(.slTextForegroundMainInverted)
                    .minimumScaleFactor(0.7)
                    .lineLimit(1)
                    .padding(EdgeInsets(top: 48, leading: 16, bottom: 40, trailing: 16))
                
                Image("onboarding")
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: 277)
                    .padding(.bottom, 48)
                
                VStack(alignment: .center) {
                    Text("Никогда не забывайте,\nчто нужно купить")
                        .multilineTextAlignment(.center)
                        .font(.semibold22)
                        .foregroundStyle(.slTextForegroundSecondary)
                        .padding(.bottom, 12)
                    Text("Создавайте списки\n и не переживайте о покупках")
                        .multilineTextAlignment(.center)
                        .font(.regular17)
                        .foregroundStyle(.slTextForegroundSecondary)
                        .padding(.bottom, 8)
                }
                
                Spacer()
                
                BaseButton(title: "Начать", action: { isOnboardingCompleted = true})
            }
            .padding(EdgeInsets(top: 30, leading: 16, bottom: 20, trailing: 16))
        }
    }
}
#Preview {
    OnboardingView(isOnboardingCompleted: .constant(false)
    )
}
