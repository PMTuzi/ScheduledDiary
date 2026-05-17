import Foundation

struct GuardianContact: Codable, Identifiable {
    var id: String = UUID().uuidString
    var userId: String
    var name: String
    var phone: String?
    var email: String?
    var relation: ContactRelation = .friend
    var createdAt: Date = Date()
    
    /// 脱敏手机号展示
    var maskedPhone: String? {
        guard let phone, phone.count >= 7 else { return phone }
        let start = phone.index(phone.startIndex, offsetBy: 3)
        let end = phone.index(phone.startIndex, offsetBy: phone.count - 4)
        return phone.replacingCharacters(in: start..<end, with: "****")
    }
    
    /// 脱敏邮箱展示
    var maskedEmail: String? {
        guard let email, email.contains("@") else { return email }
        let parts = email.split(separator: "@")
        guard parts.count == 2 else { return email }
        let namePart = String(parts[0])
        let domain = String(parts[1])
        if namePart.count <= 2 {
            return "\(namePart.first ?? "*")***@\(domain)"
        }
        return "\(namePart.prefix(2))***@\(domain)"
    }
}

enum ContactRelation: String, Codable, CaseIterable {
    case parent = "父母"
    case partner = "伴侣"
    case child = "子女"
    case sibling = "兄弟姐妹"
    case friend = "朋友"
    case other = "其他"
}
