//
//  CurrentBudgetScrollView.swift
//  MidtermApp
//
//  Created by Neha Eloore on 10/18/25.
//

import SwiftUI

struct CurrentBudgetScrollView: View {
    var body: some View {
        NavigationStack{
            ZStack{
                Color.budgetLightBlue.opacity(0.2).ignoresSafeArea()
                
                ScrollView(){
                    VStack(spacing: 20){
                        Text("Current Budgets")
                            .font(.custom("BBHSansBogle-Regular", size:45))
                            .foregroundColor(.budgetDarkBlue)
                        
                        NavigationLink(destination: BudgetDetailView(
                                             category: "Rent",
                                             amount: 975,
                                             spentStart: 100
                                         )){
                                             CardView(image: "bird4", category: "Rent", amount: 975, cadence:  "Monthly Limit")
                                         }
                        
                        NavigationLink(destination: BudgetDetailView(
                            category: "Water",
                            amount: 50,
                            spentStart: 0
                            )){
                                CardView(image: "bird3", category: "Water", amount: 50, cadence:  "Monthly Limit")
                        }
                        
                        NavigationLink(destination: BudgetDetailView(
                                                    category: "Electric",
                                                    amount: 75,
                                                    spentStart: 0
                                                )){
                                                    CardView(image: "bird2", category: "Electric", amount: 75, cadence:  "Monthly Limit")
                                                }
                        NavigationLink(destination: BudgetDetailView(
                            category: "Groceries",
                            amount: 200,
                            spentStart: 100
                        )){
                            CardView(image: "bird1", category: "Groceries", amount: 200, cadence:  "Monthly Limit")
                        }
                        
                        NavigationLink(destination: BudgetDetailView(
                            category: "Gas",
                            amount: 60,
                            spentStart: 0
                        )){
                            CardView(image: "bird4", category: "Gas", amount: 60, cadence:  "Biweekly Limit")
                        }
                        
                        NavigationLink(destination: BudgetDetailView(
                            category: "Clothes",
                            amount: 40,
                            spentStart: 100
                        )){
                            CardView(image: "bird3", category: "Clothes", amount: 40, cadence:  "Monthly Limit")
                        }
                        
                     
                    }
                    Image("bird2")
                        .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 100, height: 100)
                }
            }
        }
    }
}

#Preview {
    CurrentBudgetScrollView()
}

struct BudgetDetailView: View {
    var category: String
    var amount: Double
    var spentStart: Double
    
    @State private var spent: Double = 0
    
    private var fraction: Double {
            var f: Double = 0
            if amount > 0 {
                f = spent / amount
            }
            if f < 0 { f = 0 }
            if f > 1 { f = 1 }
            return f
        }
    
    var body: some View {
        ZStack {
            LinearGradient(
                    gradient: Gradient(colors: [Color.white, Color.budgetBlue]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
            
            VStack (spacing: 20) {
                Text(category)
                    .font(.custom("BBHSansBogle-Regular", size: 36))
                    .foregroundColor(.budgetDarkBlue)
                
                
                ZStack {
                    Circle()
                        .stroke(Color(.gray), lineWidth: 20)
                        .frame(width: 300, height: 300)
                    
                    Circle()
                        .trim(from: 0, to: fraction)
                        .stroke(Color.red, style: StrokeStyle(lineWidth: 20, lineCap: .round))
                        .rotationEffect(.degrees(-90))
                        .frame(width: 300, height: 300)
                    
                    VStack {
                        Text(spent, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                            .font(.custom("BBHSansBogle-Regular", size: 46))
                            .foregroundColor(.budgetDarkBlue)
                        Text("Spent")
                            .font(.custom("Lucida Grande", size: 18))
                            .foregroundColor(.gray)
                    }
                }
                .padding(10)
                
                Text("Remaining: \((amount - spent) < 0 ? 0 : (amount - spent), format: .currency(code: Locale.current.currency?.identifier ?? "USD"))")
                    .font(.custom("Lucida Grande", size: 18))
                    .foregroundColor(.budgetDarkBlue)
                
                let upper = amount < 1 ? 1 : amount
                Slider(value: $spent, in: 0...upper)
                    .padding(.horizontal)
                
                HStack {
                    Text("Spent: \(spent, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))")
                    Spacer()
                    Text("Limit: \(amount, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))")
                }
                .font(.custom("Lucida Grande", size: 18))
                .foregroundColor(.budgetDarkBlue)
                .padding(.horizontal)
            }
            .padding(.top)
           
        }
        
    }
    
}
#Preview {
    BudgetDetailView(category: "Groceries", amount: 100.0, spentStart: 20.0)
}
