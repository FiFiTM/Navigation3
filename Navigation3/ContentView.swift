//
//  ContentView.swift
//  Navigation3
//
//  Created by Bartosz Pabian on 16/08/2025.
//

import SwiftUI

struct ContentView: View {
    let fruits = ["Apple", "Banana", "Cherry", "Date", "Elderberry"]
    
    var body: some View {
        NavigationStack {
            List(fruits, id: \.self) { fruit in
                NavigationLink(fruit, value: fruit)
            }
            .navigationTitle("Fruits")
            .navigationDestination(for: String.self) { fruit in
                FruitDetailView(fruitName: fruit)
            }
        }
    }
}

struct FruitDetailView: View {
    let fruitName: String
    @State private var showingModal = false
    
    var body: some View {
        VStack(spacing: 30) {
            Text(fruitEmoji)
                .font(.system(size: 80))
            
            Text(fruitName)
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text(fruitDescription)
                .font(.body)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            Button("More Info") {
                showingModal = true
            }
            .buttonStyle(.borderedProminent)
            
            Spacer()
        }
        .padding()
        .navigationTitle(fruitName)
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showingModal) {
            FruitModalView(fruitName: fruitName)
        }
    }
    
    private var fruitEmoji: String {
        switch fruitName {
        case "Apple": return "🍎"
        case "Banana": return "🍌"
        case "Cherry": return "🍒"
        case "Date": return "🫒"
        case "Elderberry": return "🫐"
        default: return "🍓"
        }
    }
    
    private var fruitDescription: String {
        switch fruitName {
        case "Apple": return "A crunchy and sweet fruit that's perfect for snacking."
        case "Banana": return "A yellow fruit rich in potassium and great for smoothies."
        case "Cherry": return "Small, sweet red fruits that are delicious in desserts."
        case "Date": return "Sweet dried fruit that's naturally high in fiber."
        case "Elderberry": return "Dark purple berries known for their immune-boosting properties."
        default: return "A delicious fruit!"
        }
    }
}

struct FruitModalView: View {
    let fruitName: String
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Text("Additional Info")
                    .font(.title)
                    .fontWeight(.bold)
                
                Text(additionalInfo)
                    .font(.body)
                    .multilineTextAlignment(.center)
                    .padding()
                
                Spacer()
            }
            .padding()
            .navigationTitle(fruitName)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
    
    private var additionalInfo: String {
        switch fruitName {
        case "Apple": return "Apples contain antioxidants and fiber. They help keep the doctor away!"
        case "Banana": return "Bananas are a great source of vitamin B6 and help with muscle function."
        case "Cherry": return "Cherries contain melatonin which can help improve sleep quality."
        case "Date": return "Dates are naturally sweet and were one of the first cultivated fruits."
        case "Elderberry": return "Elderberries are often used in traditional medicine and jams."
        default: return "This fruit has many nutritional benefits!"
        }
    }
}

#Preview {
    ContentView()
}
