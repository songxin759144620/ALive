//
//  KeyChain.swift
//  ALive
//
//  Created by songxin on 2026/1/15.
//

import Foundation
import Security

/// Keychain 通用错误类型
enum KeychainError: Error, LocalizedError {
    case itemNotFound
    case duplicateItem
    case invalidItemFormat
    case unexpectedStatus(OSStatus)
    
    var errorDescription: String? {
        switch self {
        case .itemNotFound:
            return "未在钥匙串中找到指定项。"
        case .duplicateItem:
            return "钥匙串中已存在此项。"
        case .invalidItemFormat:
            return "提供的钥匙串数据格式无效。"
        case .unexpectedStatus(let status):
            return "钥匙串操作失败，系统状态码: \(status)。错误信息: \(Self.message(for: status) ?? "未知错误")"
        }
    }
    
    /// 将 OSStatus 转换为可读信息
    static func message(for status: OSStatus) -> String? {
        #if os(macOS)
        return SecCopyErrorMessageString(status, nil) as String?
        #else
        switch status {
        case errSecSuccess: return "操作成功"
        case errSecDuplicateItem: return "项目已存在"
        case errSecItemNotFound: return "未找到项目"
        case errSecAuthFailed: return "授权失败"
        case errSecParam: return "参数错误"
        case errSecAllocate: return "内存分配失败"
        default: return "未知错误 (代码: \(status))"
        }
        #endif
    }
}

/// Keychain 管理类
final class KeychainManager {
    
    /// 单例实例
    static let shared = KeychainManager()
    private init() {}
    
    private static let defaultService = Bundle.main.bundleIdentifier ?? "com.zls.hzmep"
    
    /// 通用查询字典基础
    private func baseQuery(for key: String, service: String = defaultService) -> [String: Any] {
        return [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: key,
        ]
    }
    
    // MARK: - 字符串存取
    
    /// 保存字符串到 Keychain
    /// - Parameters:
    ///   - value: 要保存的字符串
    ///   - key: 存储键名
    ///   - service: 服务标识 (默认使用 Bundle ID)
    /// - Throws: KeychainError
    func save(_ value: String, for key: String, service: String = defaultService) throws {
        guard let data = value.data(using: .utf8) else {
            throw KeychainError.invalidItemFormat
        }
        try save(data, for: key, service: service)
    }
    
    /// 从 Keychain 读取字符串
    func readString(for key: String, service: String = defaultService) throws -> String {
        let data = try read(for: key, service: service)
        
        guard let string = String(data: data, encoding: .utf8) else {
            throw KeychainError.invalidItemFormat
        }
        return string
    }
    
    // MARK: - 数据存取 (支持任何 Codable 对象)
    
    /// 保存 Data 到 Keychain
    func save(_ data: Data, for key: String, service: String = defaultService) throws {
        var query = baseQuery(for: key, service: service)
        query[kSecValueData as String] = data
        
        // 如果已存在则更新，否则添加
        let status = SecItemAdd(query as CFDictionary, nil)
        
        if status == errSecDuplicateItem {
            // 项目已存在，执行更新
            let attributes: [String: Any] = [kSecValueData as String: data]
            let updateStatus = SecItemUpdate(query as CFDictionary, attributes as CFDictionary)
            
            guard updateStatus == errSecSuccess else {
                throw KeychainError.unexpectedStatus(updateStatus)
            }
        } else if status != errSecSuccess {
            throw KeychainError.unexpectedStatus(status)
        }
    }
    
    /// 从 Keychain 读取 Data
    func read(for key: String, service: String = defaultService) throws -> Data {
        var query = baseQuery(for: key, service: service)
        query[kSecMatchLimit as String] = kSecMatchLimitOne
        query[kSecReturnData as String] = true
        
        var item: CFTypeRef?
        let status = SecItemCopyMatching(query as CFDictionary, &item)
        
        guard status == errSecSuccess else {
            if status == errSecItemNotFound {
                throw KeychainError.itemNotFound
            }
            throw KeychainError.unexpectedStatus(status)
        }
        
        guard let data = item as? Data else {
            throw KeychainError.invalidItemFormat
        }
        
        return data
    }
    
    /// 保存 Codable 对象到 Keychain (JSON 编码)
    func save<T: Codable>(_ object: T, for key: String, service: String = defaultService) throws {
        let encoder = JSONEncoder()
        encoder.outputFormatting = .prettyPrinted
        
        do {
            let data = try encoder.encode(object)
            try save(data, for: key, service: service)
        } catch {
            throw KeychainError.invalidItemFormat
        }
    }
    
    /// 从 Keychain 读取 Codable 对象
    func read<T: Codable>(for key: String, as type: T.Type, service: String = defaultService) throws -> T {
        let data = try read(for: key, service: service)
        
        do {
            let decoder = JSONDecoder()
            return try decoder.decode(type, from: data)
        } catch {
            throw KeychainError.invalidItemFormat
        }
    }
    
    // MARK: - 其他操作
    
    /// 检查 Keychain 中是否存在指定键
    func exists(for key: String, service: String = defaultService) -> Bool {
        var query = baseQuery(for: key, service: service)
        query[kSecMatchLimit as String] = kSecMatchLimitOne
        query[kSecReturnAttributes as String] = true
        
        let status = SecItemCopyMatching(query as CFDictionary, nil)
        return status == errSecSuccess
    }
    
    /// 从 Keychain 删除指定项
    func delete(for key: String, service: String = defaultService) throws {
        let query = baseQuery(for: key, service: service)
        
        let status = SecItemDelete(query as CFDictionary)
        
        guard status == errSecSuccess || status == errSecItemNotFound else {
            throw KeychainError.unexpectedStatus(status)
        }
    }
    
    /// 清空当前服务下的所有项 (谨慎使用!)
    func clearAll(for service: String = defaultService) throws {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service
        ]
        
        let status = SecItemDelete(query as CFDictionary)
        
        guard status == errSecSuccess || status == errSecItemNotFound else {
            throw KeychainError.unexpectedStatus(status)
        }
    }
}
