// String扩展 - 添加反转方法
extension String {
    /// 返回反转后的字符串
    func reversed() -> String {
        return String(self.reversed())
    }
}

// 使用示例
/*
let originalString = "Hello, World!"
let reversedString = originalString.reversed()
print("原字符串: \(originalString)")
print("反转后: \(reversedString)")
*/