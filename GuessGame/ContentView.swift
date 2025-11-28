//
//  ContentView.swift
//  GuessGame
//
//  Created by Manyuchi, Carrington C on 2025/11/27.
//

import SwiftUI

struct ContentView: View {
    
    var correctAnswer = 0
    
    var body: some View {
        VStack {
            VStack {
                Text("?")
                    .font(.system(size: 72, weight: .semibold, design: .default))
            }
            .frame(height: 350)
            HStack {
                Spacer()
                Text("Score: 0")
            }
            
            Button {
                print("test Button 2")
            } label: {
                Image("dog")
                    .frame(maxWidth: .infinity)
                    .frame(height: 60)
                    .background(Color.blue)
                    .clipShape(.rect(cornerRadius: 10))
            }
            
            Button {
                print("test Button 2")
            } label: {
                Image("cat")
                    .frame(maxWidth: .infinity)
                    .frame(height: 60)
                    .background(Color.blue)
                    .clipShape(.rect(cornerRadius: 10))            }
            
            Button {
                print("test Button 2")
            } label: {
                Image("fox")
                    .frame(maxWidth: .infinity)
                    .frame(height: 60)
                    .background(Color.blue)
                    .clipShape(.rect(cornerRadius: 10))
            }
            Spacer()

        }
        .padding()
    }
}

#Preview {
    ContentView()
}
