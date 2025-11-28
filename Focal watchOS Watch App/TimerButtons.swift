//
//  TimerButtons.swift
//  Focal
//
//  Created by Niek van de Pas on 27/06/2025.
//

import SwiftUI

struct TimerButtons: View {
//#if os(iOS)
//        let notificationFeedbackGenerator = UINotificationFeedbackGenerator()
//        let mediumFeedbackGenerator = UIImpactFeedbackGenerator(style: .medium)
//#endif

    let startPauseButton: some View = Button(action: {
            print("startpause")
//#if os(iOS)
//            timerViewModel.timerIsRunning ? mediumFeedbackGenerator.impactOccurred() : notificationFeedbackGenerator.notificationOccurred(.success)
//#endif
            // Immediately removing a second from the timer indicates visual responsiveness to the user
//            if timerViewModel.timerIsFull {
//                timerViewModel.timeRemaining = settingsManager.workTimerDuration - 1
//            }

//            timerViewModel.timerIsRunning.toggle()
        }) {
            // Overlay the actual text on hidden "Pause" text to ensure the button is always the same width,
            // https://stackoverflow.com/questions/77051742/how-to-create-a-fixed-size-swiftui-button-when-label-content-changes
            Text("Pause")
                .frame(width: 40, height: 16)
                .hidden()
//                .overlay(Text(timerViewModel.timerIsRunning ? "Pause" : "Start"))
                .overlay(Text("Start"))
                .font(.custom("Geist Mono Bold", size: 13))
                .padding(.vertical, 10)
                .padding(.horizontal, 20)
                .contentShape(Rectangle()) // This is needed to have the entire button actuate
        }

    let resetButton: some View = Button(action: {
            print("reset")
//            timerViewModel.resetTimer()
        }) {
            Text("Reset")
                .font(.custom("Geist Mono", size: 13))
                .padding(.vertical, 10)
                .padding(.horizontal, 20)
                .foregroundStyle(.primaryButton)
                .contentShape(Rectangle()) // This is needed to have the entire button actuate
        }


    var body: some View {
        HStack {
            startPauseButton
//                .disabled(timerViewModel.timeRemaining == 0)
                .foregroundColor(.white)
                .background(.primaryButton)
                .border(.black, width: 2)
                .background( // rounded border
                    RoundedRectangle(cornerRadius: 0)
                        .offset(x: 3, y: 3)
                        .fill(.black)
                )
            Spacer()
            resetButton
//                .disabled(timerViewModel.timerIsFull)
                .background(Color(red: 0.96, green: 0.96, blue: 0.96))
                .border(.black, width: 2)
                .background( // rounded border
                    RoundedRectangle(cornerRadius: 0)
                        .offset(x: 3, y: 3)
                        .fill(.black)
                )
//                .overlay(timerViewModel.timerIsFull ? GeometryReader { geometry in
//                    // Draw a red X
//                    Path { path in
//                        path.move(to: CGPoint(x: 0, y: 0))
//                        path.addLine(to: CGPoint(x: geometry.size.width, y: geometry.size.height))
//                        path.move(to: CGPoint(x: geometry.size.width, y: 0))
//                        path.addLine(to: CGPoint(x: 0, y: geometry.size.height))
//                    }
//                    .stroke(Color.red, lineWidth: 5)
//                } : nil)
        }
//        TODO: ?
//        .buttonStyle(MyButtonStyle())
    }
}
