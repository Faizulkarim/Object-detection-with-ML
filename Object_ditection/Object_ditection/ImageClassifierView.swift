//
//  ImageClassifierView.swift
//  Object_ditection
//
//  Created by Faizul 1825 on 6/8/25.
//

import Foundation
import SwiftUI
import PhotosUI

struct ImageClassifierView: View {
    @State private var selectedImage: UIImage?
    @State private var classificationResult: String = "No image selected"
    @State private var isPickerPresented = false

    var body: some View {
        VStack(spacing: 20) {
            if let image = selectedImage {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 300)
                    .cornerRadius(12)
            } else {
                Rectangle()
                    .fill(Color.gray.opacity(0.2))
                    .frame(height: 300)
                    .overlay(Text("Tap to select an image"))
                    .cornerRadius(12)
            }

            Text(classificationResult)
                .font(.headline)
                .padding()

            Button("Select Image") {
                isPickerPresented = true
            }
            .padding()
        }
        .padding()
        .sheet(isPresented: $isPickerPresented) {
            PhotoPicker(image: $selectedImage, onImagePicked: classifyImage)
        }
    }

    func classifyImage(_ image: UIImage?) {
        guard let image else {
            classificationResult = "No image selected"
            return
        }

        classify(image: image) { result in
            DispatchQueue.main.async {
                classificationResult = result
            }
        }
    }
}
