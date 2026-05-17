import SwiftUI

struct ProfileView: View {
    @State private var nickname = "小明"
    @State private var showPlantRedemption = false
    
    var body: some View {
        NavigationStack {
            Form {
                // 用户信息
                Section {
                    HStack(spacing: 14) {
                        Circle()
                            .fill(Color.green.opacity(0.2))
                            .frame(width: 56, height: 56)
                            .overlay {
                                Image(systemName: "person.fill")
                                    .font(.title2)
                                    .foregroundColor(.green)
                            }
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text(nickname)
                                .font(.headline)
                            Text("已打卡 23 天")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding(.vertical, 4)
                }
                
                // 登录方式
                Section {
                    HStack {
                        Label("手机号", systemImage: "phone")
                        Spacer()
                        Text("138****5678")
                            .foregroundColor(.secondary)
                    }
                    HStack {
                        Label("微信", systemImage: "message")
                        Spacer()
                        Text("已绑定")
                            .foregroundColor(.green)
                    }
                    HStack {
                        Label("Apple", systemImage: "apple.logo")
                        Spacer()
                        Text("未绑定")
                            .foregroundColor(.secondary)
                    }
                } header: {
                    Text("登录方式")
                }
                
                // 植物兑换
                Section {
                    Button {
                        showPlantRedemption = true
                    } label: {
                        HStack {
                            Label("实体植物兑换", systemImage: "leaf.fill")
                                .foregroundColor(.primary)
                            Spacer()
                            Text("23/99天")
                                .font(.caption)
                                .foregroundColor(.secondary)
                            Image(systemName: "chevron.right")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                }
                
                // 其他
                Section {
                    NavigationLink {
                        Text("关于后顾无忧")
                    } label: {
                        Label("关于", systemImage: "info.circle")
                    }
                    NavigationLink {
                        Text("帮助与反馈")
                    } label: {
                        Label("帮助与反馈", systemImage: "questionmark.circle")
                    }
                }
                
                // 退出登录
                Section {
                    Button("退出登录", role: .destructive) {
                        // TODO: 退出登录
                    }
                }
            }
            .navigationTitle("我的")
            .sheet(isPresented: $showPlantRedemption) {
                PlantRedemptionView()
            }
        }
    }
}

// MARK: - 植物兑换视图

struct PlantRedemptionView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var address = ""
    @State private var consecutiveDays = 23
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                if consecutiveDays >= 99 {
                    // 可兑换状态
                    VStack(spacing: 16) {
                        Text("🌸")
                            .font(.system(size: 80))
                        Text("恭喜！你的植物开花了")
                            .font(.headline)
                        Text("连续打卡99天，可以领取一盆真实的植物")
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("收货地址")
                            .font(.subheadline)
                        TextField("请输入收货地址", text: $address)
                            .textFieldStyle(.roundedBorder)
                    }
                    .padding(.horizontal)
                    
                    Button("兑换植物") {
                        // TODO: 兑换
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.green)
                    .padding()
                } else {
                    // 未达标状态
                    VStack(spacing: 16) {
                        Text("🌱")
                            .font(.system(size: 80))
                        Text("还在成长中")
                            .font(.headline)
                        Text("再打卡\(99 - consecutiveDays)天，你的植物就会开花")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        
                        ProgressView(value: Double(consecutiveDays), total: 99)
                            .progressViewStyle(.tint(.green))
                            .padding(.horizontal, 40)
                        
                        Text("\(consecutiveDays) / 99 天")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .padding(.vertical, 40)
                }
                
                Spacer()
            }
            .padding()
            .navigationTitle("实体植物兑换")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("完成") { dismiss() }
                }
            }
        }
    }
}

#Preview {
    ProfileView()
}
