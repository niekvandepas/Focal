//
//  TimerView.swift
//  Focal watchOS Watch App
//
//  Created by Niek van de Pas on 25/06/2025.
//

import SwiftUI

struct TimerView: View {
    var body: some View {
        VStack {
            Text("Timer text here")
            Spacer()

            TimerButtons()
        }
        .padding()
    }
}

#Preview {
    TimerView()
}
