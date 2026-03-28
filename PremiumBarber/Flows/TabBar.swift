//
//  TabBar.swift
//  PremiumBarber
//
//  Created by Mikhail Panfilov on 3/28/26.
//

import SwiftUI

struct TabBarView: View {
    
    var body: some View {
        
        ZStack {
            TabView {
                Tab("today", image: "todayTabIcon") {
                    EmptyTabView()
                }
                Tab("august", image: "calendarTabIcon") {
                    CalendarScreen()
                }
                Tab("clients", image: "clientsTabIcon") {
                    EmptyTabView()
                }
                Tab("payouts", image: "payoutsTabIcon") {
                    EmptyTabView()
                }
                Tab("", systemImage: "", role: .search) {
                    // Mock right tab
                }
                
            }
            .tint(.blackTint25)
            .preferredColorScheme(.dark)
            
            
            VStack {
                Spacer()
                
                HStack {
                    Spacer()
                    Button {
                        
                    } label: {
                        HStack {
                            Image("tabAvatar")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 64, height: 64)
                        }
                        .frame(width: 48, height: 48)
                        .clipShape(
                            RoundedRectangle(cornerRadius: 32, style: .circular)
                        )
                        .offset(x: -8, y: -8)
                    }
                }
            }
            .padding(20)
            .ignoresSafeArea(edges: .all)
            
        }
    }
}
