//
//  ContentView.swift
//  GuessGame
//
//  Created by Manyuchi, Carrington C on 2025/11/27.
//

import SwiftUI

struct ContentView: View {
    
    @State var correctAnswer = 0
    @State var score = 0
    @State var gameTitle = "?"
    @State var gameSubTitle = ""
    
    var body: some View {
        VStack {
            VStack {
                Text(gameTitle)
                    .font(.system(size: 42, weight: .semibold, design: .default))
                    .padding(.top, 100)
                Text(gameSubTitle)
                    .font(.system(size: 20))
                    .padding(.bottom, 100)
            }
            
            HStack {
                Spacer()
                Text("Score: \(score)")
            }
            
            Button {
                check(answer: 0)
            } label: {
                Image("dog")
                    .frame(maxWidth: .infinity)
                    .frame(height: 60)
                    .background(Color.blue)
                    .clipShape(.rect(cornerRadius: 10))
            }
            
            Button {
                check(answer: 1)
            } label: {
                Image("cat")
                    .frame(maxWidth: .infinity)
                    .frame(height: 60)
                    .background(Color.blue)
                .clipShape(.rect(cornerRadius: 10))            }
            
            Button {
                check(answer: 2)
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
    
    func check(answer: Int) {
        if answer == correctAnswer {
            score += 1
            gameTitle = "Success!"
        } else {
            if score != 0 {
                score -= 1
                gameTitle = "Ooops Wrong!"
            }
        }
        if correctAnswer == 0 {
            gameSubTitle = "Correct answer is dog"
        } else if correctAnswer == 1 {
            gameSubTitle = "Correct answer is cat"
        } else if correctAnswer == 2 {
            gameSubTitle = "Correct answer is fox"
        }
        randomiseCorrectAnswer()
    }
    
    func randomiseCorrectAnswer() {
        let randomCorrectAnswer = Int.random(in: 0..<3)
        correctAnswer = randomCorrectAnswer
    }
}

#Preview {
    ContentView()
}
