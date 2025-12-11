//
//  ContentView.swift
//  MidtermApp
//
//  Created by Neha Eloore on 10/15/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack{
            
            ZStack {
                LinearGradient(
                        gradient: Gradient(colors: [Color.white, Color.budgetBlue]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                    .ignoresSafeArea()
                
                VStack(spacing: 8) {
                    HStack {
                        Image(systemName: "dollarsign.ring")
                            .font(.system(size: 40))
                            .foregroundStyle(.budgetDarkBlue)
                        Text("Budget Bird")
                            .font(.custom("BBHSansBogle-Regular", size:45))
                            .foregroundColor(.budgetDarkBlue)
                            .fontWeight(.bold)
                        Image(systemName: "dollarsign.ring")
                            .font(.system(size: 40))
                            .foregroundStyle(.budgetDarkBlue)
                        
                    } //end of HStack
                    
                    Text("Fly into your financial future!")
                        .font(.custom("LucidaGrande", size:20))
                        .foregroundColor(.budgetDarkBlue)
                    
                    Image("bird4")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 360)
                        .clipped()
                    
                    NavigationLink(destination: SavingGoalScrollView()) {
                        Text("View Savings Goals")
                            .font(.custom("BBHSansBogle-Regular", size:25))
                            .foregroundStyle(.budgetDarkBlue)
                            .padding(10)
                            .background(Color.white.opacity(0.5))
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                    
                    
                    NavigationLink(destination: CurrentBudgetScrollView()) {
                        Text("View Current Budgets")
                            .font(.custom("BBHSansBogle-Regular", size:25))
                            .foregroundStyle(.budgetDarkBlue)
                            .padding(10)
                            .background(Color.white.opacity(0.5))
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                    .padding(10)
                    
                }
            } //end of VStack
        }
    }
}

#Preview {
    ContentView()
}
