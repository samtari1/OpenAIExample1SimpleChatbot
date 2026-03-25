//
//  ContentView.swift
//  OpenAIExample
//
//  Created by Quanpeng Yang on 3/24/26.
//

import SwiftUI

struct ContentView: View {
    @State private var appData = ApplicationData.shared
    @State private var position = ScrollPosition(idType: String.self)
    @State private var inProgress: Bool = false

    var body: some View {
        VStack {
            ScrollView {
                Text(appData.response)
                    .padding()
                    .textSelection(.enabled)
                    .id("textID")
            }
            .frame(minWidth: 350, maxWidth: .infinity, minHeight: 300, alignment: .leading)
            .background(Color.gray.opacity(0.2))
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .scrollPosition($position)
            
            HStack {
                TextField("Insert Prompt", text: $appData.prompt)
                    .textFieldStyle(.roundedBorder)
                    .disabled(inProgress)
                
                Button("Send") {
                    inProgress = true
                    Task {
                        if !appData.prompt.isEmpty {
                            // Insert prompt in chat box with bold formatting
                            var newPrompt = AttributedString("\(appData.prompt)\n\n")
                            newPrompt.font = .system(size: 16, weight: .bold)
                            appData.response.append(newPrompt)
                            
                            // Send prompt to model
                            await appData.sendPrompt()
                            inProgress = false
                        }
                    }
                }
                .buttonStyle(.borderedProminent)
                .disabled(inProgress || appData.prompt.isEmpty)
            }
        }
        .padding()
        // Automatically scroll to the bottom when the AI response updates
        .onChange(of: appData.response) {
            position.scrollTo(edge: .bottom)
        }
    }
}
