//
//  SavingGoalScrollView.swift
//  MidtermApp
//
//  Created by Neha Eloore on 10/18/25.
//

import SwiftUI

struct SavingGoalScrollView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                Color.budgetLightBlue.opacity(0.2).ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 20) {
                        
                        Text("Savings Goals")
                            .font(.custom("BBHSansBogle-Regular", size:45))
                            .foregroundColor(.budgetDarkBlue)
                        
                        
                        NavigationLink(destination: SavingGoalDetailView(
                            category: "Motorcycle",
                            amount: 15_000
                        )) {
                            CardView(image: "bird1",
                                           category: "Motorcycle",
                                           amount: 15_000,
                                           cadence: "Long-term Goal")
                        }
                        
                        NavigationLink(destination: SavingGoalDetailView(
                            category: "Tuition",
                            amount: 200
                        )) {
                            CardView(image: "bird2",
                                           category: "Tuition",
                                           amount: 200,
                                           cadence: "Short-term Goal")
                        }
                        
                        NavigationLink(destination: SavingGoalDetailView(
                            category: "Study Abroad",
                            amount: 975
                        )) {
                            CardView(image: "bird3",
                                           category: "Study Abroad",
                                           amount: 975,
                                           cadence: "Short-term Goal")
                        }
                        
                        NavigationLink(destination: SavingGoalDetailView(
                            category: "Frat Formal",
                            amount: 500
                        )) {
                            CardView(
                                image: "bird4",
                                category: "Frat Formal",
                                amount: 500,
                                cadence: "Short-term Goal"
                            )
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
}

#Preview {
    SavingGoalScrollView()
}


struct SavingGoalDetailView: View {
    var category: String
    var amount: Double

    // Got help from ChatGPT - declared these individually so that the budget values would actually save the value even if you left the view. I only used it on this view.
    @AppStorage("motorcycleSpent") private var motorcycleSpent: Double = 0
    @AppStorage("tuitionSpent")    private var tuitionSpent: Double = 0
    @AppStorage("rentSpent")       private var rentSpent: Double = 0
    @AppStorage("fratFormalSpent") private var fratFormalSpent: Double = 0

// when debugging, this is what ChatGPT recommended to use.
    private var spent: Double {
        switch category.lowercased() {
        case "motorcycle": return motorcycleSpent
        case "tuition":    return tuitionSpent
        case "rent":       return rentSpent
        case "frat formal": return fratFormalSpent
        default:           return 0
        }
    }
    // when debugging, this is what ChatGPT recommended to use.
    private var spentBinding: Binding<Double> {
        switch category.lowercased() {
        case "motorcycle": return $motorcycleSpent
        case "tuition":    return $tuitionSpent
        case "rent":       return $rentSpent
        case "frat formal": return $fratFormalSpent
        default:           return .constant(0)
        }
    }

    private var fraction: Double {
        var f = 0.0
        if amount > 0 { f = spent / amount }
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
            
            VStack(spacing: 20) {
                Text(category)
                    .font(.custom("BBHSansBogle-Regular", size: 36))
                    .foregroundColor(.budgetDarkBlue)
                
                ZStack {
                    Circle()
                        .stroke(Color(.gray), lineWidth: 20)
                        .frame(width: 300, height: 500)
                    
                    Circle()
                        .trim(from: 0, to: fraction)
                        .stroke(.budgetDarkBlue, style: StrokeStyle(lineWidth: 20, lineCap: .round))
                        .rotationEffect(.degrees(-90))
                        .frame(width: 300, height: 400)
                    
                    VStack {
                        Text(spent, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                            .font(.custom("BBHSansBogle-Regular", size: 46))
                            .foregroundColor(.budgetDarkBlue)
                        Text("Saved")
                            .font(.custom("Lucida Grande", size: 18))
                            .foregroundColor(.budgetDarkBlue)
                            
                    }
                }
                .padding(10)
                
                Text("Remaining: \((amount - spent) < 0 ? 0 : (amount - spent), format: .currency(code: Locale.current.currency?.identifier ?? "USD"))")
                    .font(.custom("Lucida Grande", size: 18))
                    .foregroundColor(.budgetDarkBlue)
                
                Slider(value: spentBinding, in: 0...(amount < 1 ? 1 : amount))
                    .padding(.horizontal)
                
                
                HStack {
                    Text("Saved: \(spent, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))")
                    
                    Spacer()
                    Text("Goal: \(amount, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))")
                    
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
    SavingGoalDetailView(category: "Tuition", amount: 200)
}
