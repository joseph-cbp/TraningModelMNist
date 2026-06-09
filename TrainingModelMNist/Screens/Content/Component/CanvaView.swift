//
//  CanvaView.swift
//  TrainingModelMNist
//
//  Created by Joseph Carlos Bezerra Pereira on 08/06/26.
//
import PencilKit
import SwiftUI

struct CanvaView: UIViewRepresentable{
    @Binding var drawing: PKCanvasView
    
    func makeUIView(context: Context) -> PKCanvasView {
        drawing.tool = PKInkingTool(.pen, color: .blue, width: 20)
        drawing.backgroundColor = .white
        drawing.drawingPolicy = .anyInput
        return drawing
    }
    
    func updateUIView(_ uiView: PKCanvasView, context: Context) {}
    
}
