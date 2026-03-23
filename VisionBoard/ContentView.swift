//
//  ContentView.swift
//  VisionBoard
//
//  Created by Daniel Flores on 22/03/26.
//

import SwiftUI

struct ContentView: View {
    @State private var travelerName: String = "Metalhead"
    @State private var favoriteSettings: String = "Faster"
    @State private var imageIntensity: Double = 1.0
    @State private var titleColor: Color = .yellow
    @State private var animateLogo: Bool = false
    
    let escenarios = ["Faster", "Harder", "Louder", "Wasteland"]
    
    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [Color.black, Color(white: 0.1)]),
                           startPoint: .top,
                           endPoint: .bottom)
                .ignoresSafeArea()
            VStack(spacing: 15) {
                VStack {
                    Text("WACKEN VISION BOARD")
                        .font(.system(size: 12, weight: .bold))
                        .tracking(5)
                        .foregroundColor(.gray)
                    Text(travelerName.isEmpty ? "TU NOMBRE" : travelerName.uppercased())
                        .font(.system(size: 32, weight: .black))
                        .foregroundColor(titleColor)
                        .multilineTextAlignment(.center)
                        .scaleEffect(animateLogo ? 1.5 : 1.0)
                }
                .padding(.top)
                Image("wacken")
                    .resizable()
                    .scaledToFill()
                    .frame(height: 220)
                    .cornerRadius(20)
                    .clipped()
                    .opacity(imageIntensity)
                    .accessibilityLabel("Foto del escenario principal de Wacken Open Air")
                    .padding(.horizontal)
                HStack(spacing: 30) {
                    VStack {
                        Image(systemName: "music.mic")
                            .font(.title2)
                        Text("Bandas")
                            .font(.caption2)
                    }
                    VStack {
                        Image(systemName: "tent.fill")
                            .font(.title2)
                        Text("Camping")
                            .font(.caption2)
                    }
                    VStack {
                        Image(systemName: "mug.fill")
                            .font(.title2)
                        Text("Holy Ground")
                            .font(.caption2)
                    }
                }
                .foregroundColor(titleColor)
                .padding(.vertical, 5)
                Form {
                    Section(header: Text("Personaliza tu Sueño").foregroundColor(.gray)) {
                        TextField("¿Quién viaja?", text: $travelerName)
                        Picker("Escenario Destino", selection: $favoriteSettings) {
                            ForEach(escenarios, id: \.self) { esc in
                                Text(esc).tag(esc)
                            }
                        }
                        ColorPicker("Color Temático", selection: $titleColor)
                        VStack(alignment: .leading) {
                            Text("Brillo del recuerdo: \(Int(imageIntensity * 100))%")
                                .font(.caption)
                            Slider(value: $imageIntensity, in: 0.2...1.0)
                                .tint(titleColor)
                        }
                    }
                    Button(action: {
                        withAnimation(.easeInOut(duration: 0.8)) {
                            animateLogo.toggle()
                        }
                    }) {
                        Text("¡RAIN OR SHINE!")
                            .bold()
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(titleColor)
                    .foregroundColor(.black)
                }
                .scrollContentBackground(.hidden)
            }
        }
    }
}

#Preview {
    ContentView()
}
