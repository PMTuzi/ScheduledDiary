import SwiftUI

struct MoodCalendarView: View {
    let checkIns: [CheckIn]
    @Environment(\.dismiss) private var dismiss
    
    @State private var selectedMonth = Date()
    
    private var calendar: Calendar { Calendar.current }
    
    private var monthString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy年M月"
        return formatter.string(from: selectedMonth)
    }
    
    private var daysInMonth: [Date] {
        guard let range = calendar.range(of: .day, in: .month, for: selectedMonth) else { return [] }
        let components = calendar.dateComponents([.year, .month], from: selectedMonth)
        return range.compactMap { day -> Date? in
            var comp = components
            comp.day = day
            return calendar.date(from: comp)
        }
    }
    
    private var firstWeekday: Int {
        guard let firstDay = daysInMonth.first else { return 0 }
        // 周一为0，周日为6
        let weekday = calendar.component(.weekday, from: firstDay)
        return (weekday + 5) % 7 // 转换为周一起始
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                // 月份切换
                HStack {
                    Button { changeMonth(-1) } label: {
                        Image(systemName: "chevron.left")
                    }
                    Spacer()
                    Text(monthString)
                        .font(.headline)
                    Spacer()
                    Button { changeMonth(1) } label: {
                        Image(systemName: "chevron.right")
                    }
                }
                .padding(.horizontal)
                
                // 星期标题
                HStack(spacing: 4) {
                    ForEach(["一", "二", "三", "四", "五", "六", "日"], id: \.self) { day in
                        Text(day)
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .frame(maxWidth: .infinity)
                    }
                }
                
                // 日历网格
                let columns = Array(repeating: GridItem(.flexible(), spacing: 4), count: 7)
                LazyVGrid(columns: columns, spacing: 8) {
                    // 前置空白
                    ForEach(0..<firstWeekday, id: \.self) { _ in
                        Color.clear.frame(height: 40)
                    }
                    
                    // 日期格子
                    ForEach(daysInMonth, id: \.self) { date in
                        let emoji = moodEmoji(for: date)
                        let isToday = calendar.isDateInToday(date)
                        
                        VStack(spacing: 2) {
                            Text("\(calendar.component(.day, from: date))")
                                .font(.caption2)
                                .foregroundColor(isToday ? .green : .primary)
                                .fontWeight(isToday ? .bold : .regular)
                            
                            if let emoji {
                                Text(emoji)
                                    .font(.system(size: 18))
                            } else {
                                Color.clear.frame(width: 18, height: 18)
                            }
                        }
                        .frame(height: 40)
                    }
                }
                .padding(.horizontal)
                
                Spacer()
            }
            .padding()
            .navigationTitle("心情日历")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("完成") { dismiss() }
                }
            }
        }
    }
    
    private func moodEmoji(for date: Date) -> String? {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let dateString = formatter.string(from: date)
        return checkIns.first(where: { $0.dayString == dateString })?.mood.rawValue
    }
    
    private func changeMonth(_ offset: Int) {
        if let newMonth = calendar.date(byAdding: .month, value: offset, to: selectedMonth) {
            withAnimation { selectedMonth = newMonth }
        }
    }
}

#Preview {
    MoodCalendarView(checkIns: [])
}
