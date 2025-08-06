//
//  ObjectDetection.swift
//  Object_ditection
//
//  Created by Faizul 1825 on 6/8/25.
//

import UIKit
import CoreML
import Vision

func classify(image: UIImage, completion: @escaping (String) -> Void) {
        guard let modelURL = Bundle.main.url(forResource: "yolo11s-cls", withExtension: "mlmodelc"),
              let model = try? MLModel(contentsOf: modelURL),
              let vnModel = try? VNCoreMLModel(for: model) else {
            completion("Failed to load model")
            return
        }
 
        guard let cgImage = image.cgImage else {
            completion("Invalid image")
            return
        }
 
        let request = VNCoreMLRequest(model: vnModel) { request, _ in
            if let results = request.results as? [VNClassificationObservation],
               let best = results.first {
                let resultText = "\(best.identifier) (\(Int(best.confidence * 100))%)"
                print(resultText)
                completion(best.identifier)
            } else {
                completion("No class detected")
            }
        }
 
        let handler = VNImageRequestHandler(cgImage: cgImage, options: [:])
        try? handler.perform([request])
    }
