//
//  HomeView.swift
//  genzbaby
//
//  Created by Abdullah and Bader on 4/8/25.
//

import SwiftUI

struct HomeView: View {
    @State private var isPressed = false

    var body: some View {
        ZStack {
            Color("MintBackground").ignoresSafeArea()

            VStack(spacing: 30) {
                Image("GZBLogo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300)

                Text("Ready for a blast from the past?")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .multilineTextAlignment(.center)

                NavigationLink(destination: LoginSignUpView()) {
                    Text("Tap to Teleport")
                        .fontWeight(.semibold)
                        .padding(.vertical, 12)
                        .padding(.horizontal, 36)
                        .background(Color("LavenderAccent"))
                        .foregroundColor(.black)
                        .clipShape(Capsule())
                        .scaleEffect(isPressed ? 0.95 : 1.0)
                        .animation(.easeInOut(duration: 0.15), value: isPressed)
                        .shadow(radius: 4)
                }
                .simultaneousGesture(
                    DragGesture(minimumDistance: 0)
                        .onChanged { _ in isPressed = true }
                        .onEnded { _ in isPressed = false }
                )
            }
            .padding()
        }
    }
}

#Preview {
    HomeView()
}

