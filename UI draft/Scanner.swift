//
//  Scanner.swift
//  UI draft
//
//  Created by TOH JUN CHEN on 17/6/26.
//
import SwiftUI

// Data Model to track completed station entries
struct StationRecord: Identifiable {
    let id = UUID()
    let name: String
    let station: String
    let score: String
}

struct Scanner: View {
    // Live Records State Array
    @State private var records: [StationRecord] = []
    
    // Modal Overlay States
    @State private var activeParticipantName = ""
    @State private var showModal = false
    @State private var selectedStation: String? = nil
    @State private var score = ""
    
    let stations = [
        "Sit-ups",
        "Push-ups",
        "Pull-ups",
        "Shuttle Run",
        "Standing Broad Jump",
        "2.4km Run"
    ]

    var body: some View {
        ZStack {
            // Background Canvas Tint
            Color(red: 0.95, green: 0.96, blue: 0.99)
                .ignoresSafeArea()
            
            // Scrollable Dashboard Layout
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 24) {
                    
                    // Main App Header
                    VStack(spacing: 8) {
                        Image(systemName: "clipboard.fill")
                            .font(.system(size: 40))
                            .foregroundColor(.blue)
                        
                        Text("Fitness Test Scoring")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(Color(red: 0.05, green: 0.1, blue: 0.22))
                        
                        Text("Record scores for all test stations")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding(.top, 20)
                    
                    // CARD 1: QR Code Camera Scanner Panel (Replicated from image_95526a.png)
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Scan QR Code")
                            .font(.system(size: 18, weight: .bold))
                            .foregroundColor(.black)
                        
                        // Camera Viewport Box
                        VStack(spacing: 14) {
                            Image(systemName: "camera.slash.fill")
                                .font(.system(size: 42))
                                .foregroundColor(.gray)
                                .opacity(0.6)
                            
                            Text("Camera is off")
                                .font(.system(size: 15, weight: .medium))
                                .foregroundColor(.gray)
                        }
                        .frame(maxWidth: .infinity)
                        .frame(height: 200)
                        .background(Color(red: 0.96, green: 0.96, blue: 0.97))
                        .cornerRadius(12)

                        Button {
                            triggerScoreModal(for: "John Doe (ID: \(Int.random(in: 1000...9999)))")
                        } label: {
                            HStack(spacing: 8) {
                                Image(systemName: "camera.fill")
                                Text("Start Scanning")
                            }
                            .font(.system(size: 15, weight: .bold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(Color.blue)
                            .cornerRadius(10)
                        }
                    }
                    .padding(20)
                    .background(Color.white)
                    .cornerRadius(16)
                    .shadow(color: Color.black.opacity(0.03), radius: 8, x: 0, y: 4)
                    
                    // CARD 2: Dynamic Activity Records List
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Activity Log Records")
                            .font(.system(size: 18, weight: .bold))
                            .foregroundColor(.black)
                        
                        if records.isEmpty {
                            // Fallback Empty State Display Window
                            VStack(spacing: 12) {
                                Image(systemName: "chart.line.uptrend.xyaxis")
                                    .font(.system(size: 40))
                                    .foregroundColor(.gray)
                                    .opacity(0.4)
                                
                                Text("No records yet")
                                    .font(.system(size: 15, weight: .semibold))
                                    .foregroundColor(.gray)
                                
                                Text("Scan a QR code to log results")
                                    .font(.system(size: 13))
                                    .foregroundColor(.secondary)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 40)
                        } else {
                            // Active Content Rows Output
                            ForEach(records) { log in
                                HStack {
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(log.name)
                                            .font(.system(size: 16, weight: .bold))
                                            .foregroundColor(.black)
                                        Text(log.station)
                                            .font(.system(size: 14))
                                            .foregroundColor(.blue)
                                    }
                                    Spacer()
                                    Text(log.score)
                                        .font(.system(size: 18, weight: .black))
                                        .foregroundColor(Color(.systemTeal))
                                }
                                .padding()
                                .background(Color(.systemGray6))
                                .cornerRadius(10)
                            }
                        }
                    }
                    .padding(20)
                    .background(Color.white)
                    .cornerRadius(16)
                    .shadow(color: Color.black.opacity(0.03), radius: 8, x: 0, y: 4)
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 30)
            }
            
            // 3. Modal Backdrop Tint Layer
            if showModal {
                Color.black.opacity(0.4)
                    .ignoresSafeArea()
                    .transition(.opacity)
                    .onTapGesture {
                        withAnimation { dismissModal() }
                    }
                
                // 4. Scoring Dropdown Form Overlay View
                VStack(alignment: .leading, spacing: 20) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Record Station Score")
                            .font(.system(size: 22, weight: .bold))
                            .foregroundColor(.black)
                        
                        HStack(spacing: 4) {
                            Text("Participant:")
                                .foregroundColor(.gray)
                            Text(activeParticipantName)
                                .bold()
                                .foregroundColor(.black)
                        }
                    }
                    
                    // Dropdown Element Container
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Select Station")
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundColor(Color(red: 0.18, green: 0.24, blue: 0.35))
                        
                        Menu {
                            ForEach(stations, id: \.self) { station in
                                Button(station) {
                                    selectedStation = station
                                    score = ""
                                }
                            }
                        } label: {
                            HStack {
                                Text(selectedStation ?? "Choose a station...")
                                    .foregroundColor(selectedStation == nil ? .gray : .black)
                                Spacer()
                                Image(systemName: "chevron.down")
                                    .foregroundColor(.gray)
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(10)
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color(.systemGray4), lineWidth: 1)
                            )
                        }
                    }
                    
                    // Score Target Field Input
                    if let station = selectedStation {
                        VStack(alignment: .leading, spacing: 8) {
                            Text(scoreUnitLabel(for: station))
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundColor(Color(red: 0.18, green: 0.24, blue: 0.35))
                            
                            TextField("Enter \(station.lowercased()) score", text: $score)
                                .keyboardType(.decimalPad)
                                .padding()
                                .background(Color.white)
                                .cornerRadius(10)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(Color.blue, lineWidth: 1.5)
                                )
                        }
                        .transition(.opacity.combined(with: .move(edge: .top)))
                    }
                    
                    // Operational Action Switches
                    HStack(spacing: 12) {
                        // Submit Button
                        Button {
                            if let station = selectedStation, !score.isEmpty {
                                let label = scoreUnitLabel(for: station).replacingOccurrences(of: "Score ", with: "")
                                let unit = label.contains("reps") ? "reps" : label.contains("cm") ? "cm" : "sec"
                                
                                let newRecord = StationRecord(
                                    name: activeParticipantName,
                                    station: station,
                                    score: "\(score) \(unit)"
                                )
                                records.append(newRecord)
                                withAnimation { dismissModal() }
                            }
                        } label: {
                            HStack {
                                Image(systemName: "checkmark")
                                Text("Submit")
                            }
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(Color(red: 0.58, green: 0.83, blue: 0.65))
                            .cornerRadius(10)
                        }
                        .disabled(selectedStation == nil || score.isEmpty)
                        .opacity(selectedStation == nil || score.isEmpty ? 0.6 : 1.0)
                        
                        // Cancel/Done Dismiss Switch
                        Button {
                            withAnimation { dismissModal() }
                        } label: {
                            HStack {
                                Image(systemName: "xmark")
                                Text("Done")
                            }
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(Color(red: 0.18, green: 0.24, blue: 0.35))
                            .frame(width: 100)
                            .padding(.vertical, 14)
                            .background(Color(.systemGray5))
                            .cornerRadius(10)
                        }
                    }
                }
                .padding(24)
                .background(Color.white)
                .cornerRadius(20)
                .padding(.horizontal, 24)
                .shadow(color: Color.black.opacity(0.2), radius: 20, x: 0, y: 10)
                .transition(.scale(scale: 0.9).combined(with: .opacity))
            }
        }
    }
    
    // Core Logic Functions
    private func triggerScoreModal(for name: String) {
        activeParticipantName = name
        withAnimation(.easeInOut(duration: 0.25)) {
            showModal = true
        }
    }
    
    private func dismissModal() {
        showModal = false
        selectedStation = nil
        score = ""
    }
    
    private func scoreUnitLabel(for station: String) -> String {
        switch station {
        case "Shuttle Run", "2.4km Run": return "Score (sec)"
        case "Standing Broad Jump": return "Score (cm)"
        default: return "Score (reps)"
        }
    }
}

#Preview {
    ContentView()
}
