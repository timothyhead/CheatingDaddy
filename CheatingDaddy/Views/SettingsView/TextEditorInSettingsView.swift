//
//  TextEditorInSettingsView.swift
//  CheatingDaddy
//
//  Created by Timothy Head on 05/08/2025.
//

import Foundation
import SwiftUI

struct TextEditorInSettingsView: View {
    
    @Binding var customPrompt: String
    let sessionType: SessionType
    
    var body: some View {
        TextEditor(text: $customPrompt)
            .frame(minHeight: 120)
            .padding(12)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.white.opacity(0.1))
                    .overlay(
                        
                     RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.white.opacity(0.2), lineWidth: 1)
                        
                    )
            )
            .foregroundColor(.white)
            .overlay(
                Group {
                    if customPrompt.isEmpty {
                        VStack {
                            HStack {
                                Text(getPlaceholderText())
                                    .foregroundColor(.white.opacity(0.5))
                                    .font(.body)
                                Spacer()
                            }
                            Spacer()
                        }
                        .padding(16)
                        .allowsHitTesting(false)
                    }
                }
            )
    }
    private func getPlaceholderText() -> String {
        switch sessionType {
        case .interview:
            return "e.g., Job: Senior iOS Developer at TechCorp\nCompany: Leading fintech startup\nBackground: 5 years iOS development, Swift expert"
        case .sales:
            return "e.g., Product: CRM Software\nTarget: Small businesses\nPrice: $99/month\nKey benefits: Automation, analytics, integrations"
        case .meeting:
            return "e.g., Meeting: Q4 Planning\nRole: Product Manager\nGoals: Discuss roadmap, resource allocation"
        case .negotiation:
            return "e.g., Context: Salary negotiation\nPosition: Software Engineer\nCurrent offer: $120k\nTarget: $140k"
        case .exam:
            return "e.g., Subject: Computer Science\nTopic: Data Structures and Algorithms\nLevel: University level"
        }
    }
}
