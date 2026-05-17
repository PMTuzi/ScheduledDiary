import SwiftUI

struct MailboxView: View {
    @State private var selectedSegment = 0
    @State private var showGuardianSettings = false
    @State private var showNewLetter = false
    
    // 示例数据
    @State private var timeLetters: [TimeLetter] = [
        TimeLetter(userId: "1", deliverDate: Calendar.current.date(byAdding: .day, value: 128, to: Date())!, content: "给2027年的自己", isToSelf: true),
        TimeLetter(userId: "1", deliverDate: Calendar.current.date(byAdding: .month, value: 3, to: Date())!, content: "妈妈生日那天的信", repeatType: .yearlyReunion),
    ]
    
    @State private var wishCards: [WishCard] = [
        WishCard(userId: "1", type: .message, title: "给妈妈的话"),
        WishCard(userId: "1", type: .wish, title: "想去北海道"),
        WishCard(userId: "1", type: .memo, title: "我的账号信息"),
    ]
    
    @State private var sealedLetters: [SealedLetter] = [
        SealedLetter(userId: "1", title: "新年愿望", content: "希望一切都好...", openDate: Calendar.current.date(byAdding: .year, value: 1, to: Date())!),
    ]
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // 子Tab切换
                Picker("信件类型", selection: $selectedSegment) {
                    Text("时光信").tag(0)
                    Text("心愿信").tag(1)
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                .padding(.top, 8)
                
                // 内容区
                ScrollView {
                    VStack(spacing: 16) {
                        switch selectedSegment {
                        case 0: timeLetterContent
                        case 1: wishCardContent
                        default: EmptyView()
                        }
                    }
                    .padding()
                }
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("信箱")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showGuardianSettings = true
                    } label: {
                        Image(systemName: "shield.fill")
                            .foregroundColor(.green)
                    }
                }
            }
            .sheet(isPresented: $showGuardianSettings) {
                GuardianSettingsView()
            }
            .sheet(isPresented: $showNewLetter) {
                NewLetterView(segment: selectedSegment) { letter in
                    // TODO: 保存信件
                }
            }
            .overlay {
                // 底部新建按钮
                VStack {
                    Spacer()
                    Button {
                        showNewLetter = true
                    } label: {
                        HStack {
                            Image(systemName: "plus.circle.fill")
                            Text(selectedSegment == 0 ? "新建时光信" : "新建心愿信")
                        }
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 14)
                        .background(Color.green)
                        .cornerRadius(25)
                        .shadow(color: .green.opacity(0.3), radius: 8, y: 4)
                    }
                    .padding(.bottom, 20)
                }
            }
        }
    }
    
    // MARK: - 时光信列表
    
    private var timeLetterContent: some View {
        VStack(spacing: 12) {
            ForEach(timeLetters) { letter in
                TimeLetterRow(letter: letter)
            }
            
            // 封存信
            if !sealedLetters.isEmpty {
                SectionHeader(title: "封存信")
                
                ForEach(sealedLetters) { letter in
                    SealedLetterRow(letter: letter)
                }
            }
            
            if timeLetters.isEmpty && sealedLetters.isEmpty {
                EmptyStateView(
                    icon: "envelope.open",
                    title: "还没有时光信",
                    subtitle: "写一封信，穿越时间，抵达未来"
                )
            }
        }
    }
    
    // MARK: - 心愿信列表
    
    private var wishCardContent: some View {
        VStack(spacing: 12) {
            ForEach(wishCards) { card in
                WishCardRow(card: card)
            }
            
            if wishCards.isEmpty {
                EmptyStateView(
                    icon: "heart.text.square",
                    title: "还没有心愿信",
                    subtitle: "有什么话，想留给在乎的人？"
                )
            }
        }
    }
}

// MARK: - 时光信行

struct TimeLetterRow: View {
    let letter: TimeLetter
    
    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: letter.isToSelf ? "person.crop.circle" : "envelope")
                .font(.title2)
                .foregroundColor(.green)
                .frame(width: 40)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(letter.content)
                    .font(.subheadline)
                    .lineLimit(1)
                
                HStack(spacing: 8) {
                    Text("还有\(letter.daysUntilDelivery)天送达")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    if letter.repeatType == .yearlyReunion {
                        Text("每年重逢")
                            .font(.caption2)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(Color.green.opacity(0.1))
                            .cornerRadius(4)
                            .foregroundColor(.green)
                    }
                }
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
    }
}

// MARK: - 封存信行

struct SealedLetterRow: View {
    let letter: SealedLetter
    
    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: "lock.fill")
                .font(.title2)
                .foregroundColor(.orange)
                .frame(width: 40)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(letter.title)
                    .font(.subheadline)
                    .lineLimit(1)
                
                Text("还有\(letter.daysUntilOpen)天开启")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
    }
}

// MARK: - 心愿信行

struct WishCardRow: View {
    let card: WishCard
    
    var body: some View {
        HStack(spacing: 14) {
            Text(card.type.icon)
                .font(.title)
                .frame(width: 40)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(card.title)
                    .font(.subheadline)
                
                Text(card.type.rawValue)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            if !card.recipientContactIds.isEmpty {
                Image(systemName: "person.2")
                    .font(.caption)
                    .foregroundColor(.green)
            }
            
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
    }
}

// MARK: - 区块标题

struct SectionHeader: View {
    let title: String
    
    var body: some View {
        HStack {
            Text(title)
                .font(.subheadline)
                .foregroundColor(.secondary)
            Spacer()
        }
        .padding(.top, 8)
    }
}

// MARK: - 空状态

struct EmptyStateView: View {
    let icon: String
    let title: String
    let subtitle: String
    
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 40))
                .foregroundColor(.gray.opacity(0.5))
            
            Text(title)
                .font(.headline)
                .foregroundColor(.secondary)
            
            Text(subtitle)
                .font(.caption)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding(.vertical, 40)
    }
}

#Preview {
    MailboxView()
}
