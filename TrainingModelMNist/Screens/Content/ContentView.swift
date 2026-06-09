//
//  ContentView.swift
//  TrainingModelMNist
//
//  Created by Joseph Carlos Bezerra Pereira on 08/06/26.
//

import SwiftUI
import PencilKit

struct ContentView: View {
    @State private var vm = ContentViewModel()
    
    @ViewBuilder
    private var canva: some View {
        CanvaView(drawing: $vm.canvasView)
            .frame(width: 280, height: 280)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color.gray.opacity(0.4), lineWidth: 1)
            )
            .shadow(radius: 3)
    }
    
    @ViewBuilder
    private var predictionLabel: some View {
        Text(vm.prediction)
            .font(.title3.bold())
            .foregroundStyle(.purple)
            .multilineTextAlignment(.center)
    }
    
    @ViewBuilder
    private var buttons: some View {
        HStack(spacing: 12) {
            Button {
                vm.canvasView.drawing = PKDrawing()
                vm.prediction = "?"
                vm.confidence = 0
            } label: {
                Label("Limpar", systemImage: "trash")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color(.systemGray5))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            
            Button {
                vm.onPressButton()
            } label: {
                Label("Reconhecer", systemImage: "brain")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(.purple)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
        }
        .font(.headline)
    }
    
    var body: some View {
        NavigationStack{
            canva
            predictionLabel
            buttons
        }
        .padding()
        .navigationTitle("✏️ Adivinha o Número!")
    }
}
#Preview {
    ContentView()
}
