import SwiftUI

struct GuardianSettingsView: View {
    @Environment(\.dismiss) private var dismiss
    
    @State private var guardianEnabled = false
    @State private var selectedCycle: CheckInCycle = .daily
    @State private var showPreAuthConfirmation = false
    
    // 示例守护联系人
    @State private var contacts: [GuardianContact] = [
        GuardianContact(userId: "1", name: "妈妈", phone: "13812345678", relation: .parent),
    ]
    
    @State private var signalStrength = 4 // 0-4
    
    var body: some View {
        NavigationStack {
            Form {
                // 守护模式开关
                Section {
                    Toggle(isOn: $guardianEnabled) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("守护模式")
                                .font(.headline)
                            Text(guardianEnabled ? "已开启，默默守候" : "未开启")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                    .tint(.green)
                    .onChange(of: guardianEnabled) { _, newValue in
                        if newValue {
                            showPreAuthConfirmation = true
                        }
                    }
                } header: {
                    Text("守护模式")
                }
                
                // 信号状态（仅守护模式开启时显示）
                if guardianEnabled {
                    Section {
                        HStack {
                            Text("当前信号")
                            Spacer()
                            HStack(spacing: 2) {
                                ForEach(0..<4, id: \.self) { index in
                                    RoundedRectangle(cornerRadius: 1)
                                        .fill(index < signalStrength ? Color.green : Color.gray.opacity(0.3))
                                        .frame(width: 6, height: 12 + CGFloat(index) * 4)
                                }
                            }
                            Text(signalStrength == 4 ? "信号满格" : "信号减弱")
                                .font(.caption)
                                .foregroundColor(signalStrength == 4 ? .green : .orange)
                        }
                    } header: {
                        Text("信号状态")
                    }
                    
                    // 打卡周期
                    Section {
                        Picker("打卡周期", selection: $selectedCycle) {
                            ForEach(CheckInCycle.allCases, id: \.self) { cycle in
                                Text(cycle.rawValue).tag(cycle)
                            }
                        }
                        
                        HStack {
                            Text("守护触发条件")
                            Spacer()
                            Text("超过\(selectedCycle.triggerDays)天未打卡")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    } header: {
                        Text("打卡周期")
                    }
                    
                    // 守护联系人
                    Section {
                        ForEach(contacts) { contact in
                            HStack {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(contact.name)
                                        .font(.subheadline)
                                    HStack(spacing: 8) {
                                        if let phone = contact.maskedPhone {
                                            Text(phone)
                                                .font(.caption)
                                                .foregroundColor(.secondary)
                                        }
                                        Text(contact.relation.rawValue)
                                            .font(.caption2)
                                            .padding(.horizontal, 6)
                                            .padding(.vertical, 2)
                                            .background(Color.green.opacity(0.1))
                                            .cornerRadius(4)
                                    }
                                }
                                Spacer()
                            }
                        }
                        
                        Button {
                            // TODO: 添加守护联系人
                        } label: {
                            Label("添加守护联系人", systemImage: "plus.circle")
                                .foregroundColor(.green)
                        }
                    } header: {
                        Text("守护联系人")
                    }
                    
                    // 守护流程说明
                    Section {
                        VStack(alignment: .leading, spacing: 12) {
                            GuardianFlowStep(icon: "bell.fill", title: "APP推送", subtitle: "第1天", color: .blue)
                            GuardianFlowStep(icon: "message.fill", title: "短信通知", subtitle: "第3天", color: .orange)
                            GuardianFlowStep(icon: "phone.fill", title: "电话联系", subtitle: "第7天", color: .red)
                            GuardianFlowStep(icon: "heart.fill", title: "点亮心愿信", subtitle: "再等7天后", color: .green)
                        }
                        .padding(.vertical, 8)
                    } header: {
                        Text("守护流程")
                    } footer: {
                        Text("如果超过\(selectedCycle.triggerDays)天未打卡，将依次通过以上方式联系你。如果均未收到回复，将点亮你的心愿信。")
                            .font(.caption)
                    }
                }
            }
            .navigationTitle("守护设置")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("完成") { dismiss() }
                }
            }
            .alert("开启守护模式", isPresented: $showPreAuthConfirmation) {
                Button("取消") {
                    guardianEnabled = false
                }
                Button("确认开启") {
                    // 确认开启守护模式
                }
            } message: {
                Text("开启后，如果超过\(selectedCycle.triggerDays)天未打卡且无法联系到你，平台将点亮你的心愿信给守护联系人。你确认授权吗？")
            }
        }
    }
}

struct GuardianFlowStep: View {
    let icon: String
    let title: String
    let subtitle: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(color)
                .frame(width: 24)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline)
                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
        }
    }
}

#Preview {
    GuardianSettingsView()
}
