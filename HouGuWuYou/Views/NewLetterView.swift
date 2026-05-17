import SwiftUI

struct NewLetterView: View {
    let segment: Int
    let onSave: (String) -> Void
    
    @Environment(\.dismiss) private var dismiss
    
    // 时光信字段
    @State private var deliverDate = Calendar.current.date(byAdding: .year, value: 1, to: Date())!
    @State private var repeatType: RepeatType = .once
    @State private var isToSelf = false
    
    // 心愿信字段
    @State private var wishCardType: WishCardType = .message
    @State private var title = ""
    
    // 共享字段
    @State private var content = ""
    
    var body: some View {
        NavigationStack {
            Form {
                if segment == 0 {
                    // 时光信
                    Section {
                        DatePicker("送达日期", selection: $deliverDate, in: Calendar.current.date(byAdding: .day, value: 1, to: Date())!, displayedComponents: .date)
                        
                        Picker("重复方式", selection: $repeatType) {
                            ForEach(RepeatType.allCases, id: \.self) { type in
                                Text(type.rawValue).tag(type)
                            }
                        }
                        
                        Toggle("写给未来的自己", isOn: $isToSelf)
                            .tint(.green)
                    } header: {
                        Text("时光信设置")
                    }
                } else {
                    // 心愿信
                    Section {
                        Picker("卡片类型", selection: $wishCardType) {
                            ForEach(WishCardType.allCases, id: \.self) { type in
                                HStack {
                                    Text(type.icon)
                                    Text(type.rawValue)
                                }.tag(type)
                            }
                        }
                        .pickerStyle(.segmented)
                    } header: {
                        Text("选择类型")
                    } footer: {
                        Text(wishCardType.guidance)
                            .font(.caption)
                    }
                }
                
                // 内容编辑
                Section {
                    if segment == 1 {
                        TextField("标题", text: $title)
                    }
                    
                    TextField("写点什么...", text: $content, axis: .vertical)
                        .lineLimit(5...10)
                } header: {
                    Text(segment == 0 ? "信件内容" : "卡片内容")
                }
            }
            .navigationTitle(segment == 0 ? "新建时光信" : "新建心愿信")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("取消") { dismiss() }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("保存") {
                        onSave(content)
                        dismiss()
                    }
                    .fontWeight(.semibold)
                    .foregroundColor(.green)
                    .disabled(content.isEmpty && (segment == 1 && title.isEmpty))
                }
            }
        }
    }
}

#Preview {
    NewLetterView(segment: 0) { _ in }
}
