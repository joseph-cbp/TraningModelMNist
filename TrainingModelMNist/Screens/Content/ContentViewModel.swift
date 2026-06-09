//
//  ContentViewModel.swift
//  TrainingModelMNist
//
//  Created by Joseph Carlos Bezerra Pereira on 08/06/26.
//
import Foundation
import Vision
import SwiftUI
import CoreML
import PencilKit

@Observable
class ContentViewModel {
    var canvasView: PKCanvasView = .init()
    var prediction: String = "?"
    var confidence: Float = 0.0
    var isProcessing: Bool = false
    
    public func onPressButton(){
        Task{
            let bounds = CGRect(x: 0, y: 0, width: 280, height: 280)
            let drawing = canvasView.drawing.image(from: bounds, scale: 1.0)
            classify(drawing)
        }
    }
    
    private func classify(_ image: UIImage){
        do{
            let model = try VNCoreMLModel(for: MNistTrainingJoseph(configuration: .init()).model)
            let request = createRequest(model: model)
            guard let cgImage = image.cgImage else { return }
            handleVision(cgImage: cgImage, request: request)
        } catch {
            self.prediction = "Erro ao classificar modelo."
        }
    }
    
    private func createRequest(model: VNCoreMLModel) -> VNCoreMLRequest {
        return VNCoreMLRequest(model: model) { request, _ in
            guard let results = request.results as? [VNClassificationObservation] else { return }
            let topResult = results.prefix(3)
            
            DispatchQueue.main.async { [weak self] in
                self?.prediction = topResult.map{
                    "\($0.identifier) - \(Int($0.confidence * 100))%"
                }.joined(separator: "\n")
                self?.confidence = results.first?.confidence ?? 0.0
            }
        }
    }
    
    private func handleVision(cgImage: CGImage, request: VNCoreMLRequest){
        DispatchQueue.global(qos: .userInitiated).async {[weak self] in
            do {
                let handler = VNImageRequestHandler(cgImage: cgImage, options: [:])
                try handler.perform([request])
            } catch {
                self?.prediction = "Erro ao executar vision"
            }
        }
    }
}
