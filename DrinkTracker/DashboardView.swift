//
//  DashboardView.swift
//  DrinkTracker
//
//  Created by David Harris on 26/02/2026.
//

//
//  DashboardView.swift
//  DrinkTracker
//

import SwiftUI
import SwiftData
import Charts

struct DashboardView: View {

    @AppStorage("selectedTheme") private var selectedTheme: String?
    var theme: DrinkTheme

    @Environment(\.modelContext) private var context
    @Query(sort: \DrinkEntry.date) private var entries: [DrinkEntry]

    @State private var showResetAlert = false
    @State private var displayMode = 0

    // MARK: - Theme Colors
    var accentColor: Color {
        theme == .monster ? .cyan : .red
    }

    var dynamicAccent: Color {
        todayCaffeine > dailyLimit ? .red : accentColor
    }

    // MARK: - Limits
    let dailyLimit = 400

    // MARK: - Today Count
    var todayCount: Int {
        let today = Calendar.current.startOfDay(for: Date())
        return entries
            .filter {
                $0.type == theme.rawValue &&
                Calendar.current.isDate($0.date, inSameDayAs: today)
            }
            .reduce(0) { $0 + $1.quantity }
    }

    // MARK: - Today Caffeine
    var todayCaffeine: Int {
        let today = Calendar.current.startOfDay(for: Date())
        return entries
            .filter {
                $0.type == theme.rawValue &&
                Calendar.current.isDate($0.date, inSameDayAs: today)
            }
            .reduce(0) { $0 + $1.caffeineMg }
    }

    // MARK: - Progress
    var caffeineProgress: Double {
        min(Double(todayCaffeine) / Double(dailyLimit), 1.0)
    }

    // MARK: - Week Count
    var weekCount: Int {
        let calendar = Calendar.current
        let weekStart = calendar.dateInterval(of: .weekOfYear, for: Date())!.start
        return entries
            .filter {
                $0.type == theme.rawValue &&
                $0.date >= weekStart
            }
            .reduce(0) { $0 + $1.quantity }
    }

    // MARK: - Month Count
    var monthCount: Int {
        let calendar = Calendar.current
        let monthStart = calendar.dateInterval(of: .month, for: Date())!.start
        return entries
            .filter {
                $0.type == theme.rawValue &&
                $0.date >= monthStart
            }
            .reduce(0) { $0 + $1.quantity }
    }

    // MARK: - Streak
    var streakCount: Int {
        let calendar = Calendar.current

        let grouped = Dictionary(grouping: entries.filter { $0.type == theme.rawValue }) {
            calendar.startOfDay(for: $0.date)
        }

        var streak = 0
        var currentDate = calendar.startOfDay(for: Date())

        while grouped[currentDate] != nil {
            streak += 1
            guard let previousDay = calendar.date(byAdding: .day, value: -1, to: currentDate) else { break }
            currentDate = previousDay
        }

        return streak
    }

    // MARK: - Total Drinks
    var totalDrinks: Int {
        entries
            .filter { $0.type == theme.rawValue }
            .reduce(0) { $0 + $1.quantity }
    }

    // MARK: - Display Value (Ring Mode Switch)
    var displayValue: String {
        switch displayMode {
        case 0:
            return "\(todayCount)"
        case 1:
            return "\(todayCaffeine) mg"
        case 2:
            return "\(streakCount) 🔥"
        case 3:
            return "\(totalDrinks)"
        default:
            return "\(todayCount)"
        }
    }

    // MARK: - Chart Data
    func last7DaysData() -> [(label: String, mg: Int)] {
        let calendar = Calendar.current
        var result: [(String, Int)] = []

        for offset in (0..<7).reversed() {
            if let day = calendar.date(byAdding: .day, value: -offset, to: Date()) {
                let totalMg = entries
                    .filter {
                        $0.type == theme.rawValue &&
                        calendar.isDate($0.date, inSameDayAs: day)
                    }
                    .reduce(0) { $0 + $1.caffeineMg }

                let formatter = DateFormatter()
                formatter.dateFormat = "E"

                result.append((formatter.string(from: day), totalMg))
            }
        }

        return result
    }

    // MARK: - Smart Insight
    var insightText: String {

        let data = last7DaysData()
        let maxDay = data.max(by: { $0.mg < $1.mg })

        let weekendTotal = data
            .filter { $0.label == "Sat" || $0.label == "Sun" }
            .reduce(0) { $0 + $1.mg }

        let weekdayTotal = data
            .filter { !($0.label == "Sat" || $0.label == "Sun") }
            .reduce(0) { $0 + $1.mg }

        if todayCaffeine > dailyLimit {
            return "⚠️ You exceeded your daily limit."
        }

        if weekendTotal > weekdayTotal {
            return "You consume more caffeine on weekends."
        }

        if let maxDay = maxDay, maxDay.mg > 0 {
            return "Your highest caffeine day was \(maxDay.label)."
        }

        return "You’re maintaining steady caffeine levels."
    }

    // MARK: - Reset
    private func resetCurrentTheme() {
        let filtered = entries.filter { $0.type == theme.rawValue }
        for entry in filtered {
            context.delete(entry)
        }
    }

    // MARK: - UI
    var body: some View {

        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 25) {

                // Top Bar
                HStack {

                    Button {
                        selectedTheme = nil
                    } label: {
                        Image(systemName: "arrow.2.circlepath")
                            .foregroundColor(dynamicAccent)
                            .shadow(color: dynamicAccent, radius: 10)
                    }

                    Spacer()

                    Button {
                        showResetAlert = true
                    } label: {
                        Image(systemName: "trash")
                            .foregroundColor(dynamicAccent)
                            .shadow(color: dynamicAccent, radius: 10)
                    }
                }
                .padding(.horizontal)
                .alert("Reset Count?", isPresented: $showResetAlert) {
                    Button("Cancel", role: .cancel) {}
                    Button("Reset", role: .destructive) {
                        resetCurrentTheme()
                    }
                } message: {
                    Text("This will delete all \(theme.rawValue) entries.")
                }

                // Today Section
                VStack(spacing: 12) {

                    Text("Today")
                        .foregroundColor(.white.opacity(0.6))
                        .font(.headline)

                    ZStack {

                        Circle()
                            .stroke(Color.white.opacity(0.1), lineWidth: 12)
                            .frame(width: 200, height: 200)

                        Circle()
                            .trim(from: 0, to: caffeineProgress)
                            .stroke(dynamicAccent,
                                    style: StrokeStyle(lineWidth: 12,
                                                       lineCap: .round))
                            .rotationEffect(.degrees(-90))
                            .frame(width: 200, height: 200)
                            .shadow(color: dynamicAccent,
                                    radius: todayCaffeine > 300 ? 25 : 10)
                            .animation(.easeInOut, value: caffeineProgress)

                        Text(displayValue)
                            .foregroundColor(dynamicAccent)
                            .font(.system(size: 50, weight: .black))
                            .contentTransition(.numericText())
                            .animation(.easeInOut, value: displayMode)
                    }
                    .onTapGesture {
                        displayMode = (displayMode + 1) % 4
                    }

                    Text("\(todayCaffeine) mg caffeine")
                        .foregroundColor(.white.opacity(0.7))
                        .font(.subheadline)

                    Text("🔥 \(streakCount) day streak")
                        .foregroundColor(.orange)
                        .font(.subheadline)
                }

                // Chart
                VStack(alignment: .leading, spacing: 6) {

                    Text("7 Day Trend")
                        .foregroundColor(.white.opacity(0.6))
                        .font(.caption)

                    Chart {
                        ForEach(last7DaysData(), id: \.label) { day in
                            BarMark(
                                x: .value("Day", day.label),
                                y: .value("Mg", day.mg)
                            )
                            .foregroundStyle(dynamicAccent)
                            .cornerRadius(4)
                        }
                    }
                    .frame(height: 120)

                    Text(insightText)
                        .foregroundColor(.white.opacity(0.6))
                        .font(.footnote)
                        .multilineTextAlignment(.center)
                        .padding(.top, 4)
                }
                .padding(.horizontal)

                // Week / Month Cards
                HStack(spacing: 16) {

                    StatCard(
                        title: "Week",
                        value: weekCount,
                        color: dynamicAccent
                    )

                    StatCard(
                        title: "Month",
                        value: monthCount,
                        color: dynamicAccent
                    )
                }

                Spacer(minLength: 10)

                // Can
                SpinningCanButton(
                    theme: theme,
                    accentColor: dynamicAccent,
                    action: addDrink
                )
                .frame(height: 200)
                .layoutPriority(1)
            }
            .padding(.top, 10)
        }
    }

    // MARK: - Add Drink
    private func addDrink() {

        let caffeine = theme == .monster ? 160 : 80

        let newEntry = DrinkEntry(
            type: theme.rawValue,
            caffeineMg: caffeine
        )

        context.insert(newEntry)

        let generator = UIImpactFeedbackGenerator(style: .heavy)
        generator.impactOccurred()
    }
}
