//
//  ContentView.swift
//  DiceRoller
//
//  Created by USER922-15 on 15/11/2568 BE.
//

import SwiftUI

struct ContentView: View {
    @State private var number = 1
    @State private var number2 = 1
    @State private var number3 = 1
    var body: some View {
        Text("ทอยลูกเต๋า")
            .font(.system(size: 30))
            .bold()
            .padding()
            
        HStack{
            VStack{
                Image(systemName: "die.face.\(number)")
                    .font(.system(size: 100))
                Button(
                    action: {
                        withAnimation{
                            number = Int.random(in: 1...6)
                        }
                    },
                    label: {
                        Text("สุ่ม")
                    })
                .buttonStyle(.bordered)
            }
            
            VStack{
                Image(systemName: "die.face.\(number2)")
                    .font(.system(size: 100))
                Button(
                    action: {
                        withAnimation{
                            number2 = Int.random(in: 1...6)
                        }
                        },
                    label: {
                        Text("สุ่ม")
                    })
                .buttonStyle(.bordered)
            }
            
            VStack{
                Image(systemName: "die.face.\(number3)")
                    .font(.system(size: 100))
                Button(
                    action: {
                        withAnimation{
                            number3 = Int.random(in: 1...6)
                        }
                    },
                    label: {
                        Text("สุ่ม")
                    })
                .buttonStyle(.bordered)
            }
        }
        
        Text("\(number+number2+number3)")
            .font(.system(size: 100))
        Button(
            action: {
                number = 1
                number2 = 1
                number3 = 1
            },
            label: {
                Text("Reset")
                    .underline()
            })
    }
}

#Preview {
    ContentView()
}
