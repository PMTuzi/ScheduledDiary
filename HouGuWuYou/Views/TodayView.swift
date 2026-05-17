import SwiftUI

struct TodayView: View {
    @State private var selectedMood: MoodType?
    @State private var noteText = ""
    @State private var hasCheckedInToday = false
    @State private var showCheckInAnimation = false
    @State private var showCalendar = false
    
    // 示例数据
    @State private var consecutiveDays = 23
    @State private var plantStage: PlantStage = .sprout
    @State private var checkIns: [CheckIn] = []
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // 植物状态区
                    plantSection
                    
                    // 心情选择 + 打卡区
                    if !hasCheckedInToday {
                        checkInSection
                    } else {
                        checkedInSection
                    }
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("今日")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showCalendar = true
                    } label: {
                        Image(systemName: "calendar")
                    }
                }
            }
            .sheet(isPresented: $showCalendar) {
                MoodCalendarView(checkIns: checkIns)
            }
        }
    }
    
    // MARK: - 植物状态区
    
    private var plantSection: some View {
        VStack(spacing: 12) {
            // 植物动画
            ZStack {
                Circle()
                    .fill(Color.green.opacity(0.1))
                    .frame(width: 120, height: 120)
                
                Text(plantStage.emoji)
                    .font(.system(size: 60))
                    .scaleEffect(showCheckInAnimation ? 1.3 : 1.0)
                    .animation(.spring(response: 0.4), value: showCheckInAnimation)
            }
            
            // 连续天数
            HStack(spacing: 4) {
                Text("第")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                Text("\(consecutiveDays)")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.green)
                Text("天")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            // 进度条（99天目标）
            ProgressView(value: Double(consecutiveDays), total: 99)
                .progressViewStyle(.tint(.green))
                .padding(.horizontal, 40)
            
            Text("连续打卡99天，领取一盆真实的植物 🌱")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.04), radius: 8, y: 2)
    }
    
    // MARK: - 打卡区
    
    private var checkInSection: some View {
        VStack(spacing: 20) {
            Text("今天心情怎么样？")
                .font(.headline)
                .foregroundColor(.primary)
            
            // 心情选择
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 5), spacing: 16) {
                ForEach(MoodType.allCases, id: \.self) { mood in
                    Button {
                        withAnimation(.easeInOut(duration: 0.15)) {
                            selectedMood = (selectedMood == mood) ? nil : mood
                        }
                    } label: {
                        Text(mood.rawValue)
                            .font(.system(size: 32))
                            .scaleEffect(selectedMood == mood ? 1.2 : 1.0)
                            .animation(.spring(response: 0.2), value: selectedMood)
                            .background(
                                Circle()
                                    .fill(selectedMood == mood ? Color.green.opacity(0.15) : Color.clear)
                                    .frame(width: 50, height: 50)
                            )
                    }
                }
            }
            
            // 短文本输入
            TextField("今天的心情...", text: $noteText, axis: .vertical)
                .lineLimit(2...4)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
            
            // 打卡按钮
            Button {
                performCheckIn()
            } label: {
                HStack {
                    Image(systemName: "leaf.fill")
                    Text("打卡")
                        .fontWeight(.semibold)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(selectedMood != nil ? Color.green : Color.gray.opacity(0.3))
                .foregroundColor(.white)
                .cornerRadius(12)
            }
            .disabled(selectedMood == nil)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.04), radius: 8, y: 2)
    }
    
    // MARK: - 已打卡状态
    
    private var checkedInSection: some View {
        VStack(spacing: 16) {
            Text("今天已打卡 ✅")
                .font(.headline)
                .foregroundColor(.green)
            
            if let lastCheckIn = checkIns.last {
                HStack(spacing: 8) {
                    Text(lastCheckIn.mood.rawValue)
                        .font(.title)
                    if !lastCheckIn.note.isEmpty {
                        Text(lastCheckIn.note)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .lineLimit(2)
                    }
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.green.opacity(0.05))
                .cornerRadius(12)
            }
            
            Text("明天再来记录心情吧 🌱")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.04), radius: 8, y: 2)
    }
    
    // MARK: - Actions
    
    private func performCheckIn() {
        guard let mood = selectedMood else { return }
        
        let checkIn = CheckIn(
            userId: "current_user",
            mood: mood,
            note: noteText
        )
        checkIns.append(checkIn)
        
        withAnimation {
            hasCheckedInToday = true
            consecutiveDays += 1
            plantStage = PlantStage.from(days: consecutiveDays)
            showCheckInAnimation = true
        }
        
        // 植物动画复位
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            showCheckInAnimation = false
        }
    }
}

#Preview {
    TodayView()
}
