//
//  CardView.swift
//  MidtermApp
//
//  Created by Neha Eloore on 10/19/25.
//

import SwiftUI

struct CardView: View {
        var image: String
        var category: String
        var amount: Double
        var cadence: String
        
        var body: some View {
            ZStack {
                Color.budgetBlue
                    .cornerRadius(10)
                    .shadow(radius: 4)
                
                VStack{
                    HStack {
                        ZStack{
                            Circle()
                                .fill(Color.budgetLightBlue)
                                .frame(width: 125, height: 125)

                            
                            Image(image)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                    
                        }
                        .padding(5)
                        .offset(x: -10)
                        
                        
                        VStack(alignment: .leading) {
                            
                            Text(category)
                                .font(.custom("BBHSansBogle-Regular", size:30))
                                .foregroundColor(.budgetDarkBlue)
                            
                            Text(amount, format: .currency(code: "USD"))
                                .font(.custom("BBHSansBogle-Regular", size:30))
                                .fontWeight(.black)
                                .foregroundColor(.budgetDarkBlue)
                                .lineLimit(3)
                            
                            Text(cadence)
                                .font(.custom("LucidaGrande", size:15))
                                .foregroundColor(.budgetDarkBlue)
                            
                        }//end of VStack
                        
                        Spacer()
                    }
                    .padding()
                }
                .cornerRadius(10)
                
                .padding([.top, .horizontal])
            }
            .frame(width: 350, height: 250)
        }
    }


#Preview {
    CardView(image: "bird1", category: "Groceries", amount: 200, cadence:  "Monthly")
}

struct SavingsGoal: View {
    var image: String
    var category: String
    var amount: Double
    var date: String
    
    var body: some View {
        ZStack {
            Color.budgetBlue
                .cornerRadius(10)
                .shadow(radius: 4)
            
            VStack{
                HStack {
                    ZStack{
                        Circle()
                            .fill(Color.white)
                            .opacity(0.5)
                            .frame(width: 125, height: 125)

                        
                        Image(image)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                
                    }
                    .padding(5)
                    .offset(x: -10)
                    
                    
                    VStack(alignment: .leading) {
                        
                        Text(category)
                            .font(.custom("BBHSansBogle-Regular", size:40))
                            .foregroundColor(.budgetDarkBlue)
                        
                        Text(amount, format: .currency(code: "USD"))
                            .font(.custom("BBHSansBogle-Regular", size:20))
                            .fontWeight(.black)
                            .foregroundColor(.budgetDarkBlue)
                            .lineLimit(3)
                        
                        Text(date)
                            .font(.caption)
                            .foregroundColor(.budgetDarkBlue)
                        
                    }//end of VStack
                    
                    Spacer()
                }
                .padding()
            }
            .cornerRadius(10)
            
            .padding([.top, .horizontal])
        }
        .frame(width: 350, height: 250)
    }
    
}
#Preview {
    SavingsGoal(image: "bird1", category: "Groceries", amount: 200, date:  "06/01/2021")
}

