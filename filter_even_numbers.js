/**
 * 过滤数组中的偶数
 * @param {number[]} arr - 输入的数字数组
 * @returns {number[]} - 返回只包含偶数的新数组
 */
function filterEvenNumbers(arr) {
    return arr.filter(num => num % 2 === 0);
}

/**
 * 将过滤后的偶数数组保存到随机命名的文件中
 * @param {number[]} arr - 输入的数字数组
 * @param {string} [prefix='even_numbers_'] - 文件名前缀
 * @returns {string} - 返回生成的文件名
 */
function saveEvenNumbersToFile(arr, prefix = 'even_numbers_') {
    const evenNumbers = filterEvenNumbers(arr);
    
    // 生成随机文件名
    const randomSuffix = Math.floor(Math.random() * 1000000000).toString();
    const filename = `${prefix}${randomSuffix}.json`;
    
    // 将偶数数组转换为JSON字符串
    const data = JSON.stringify(evenNumbers, null, 2);
    
    // 使用Node.js的fs模块写入文件
    const fs = require('fs');
    fs.writeFileSync(filename, data);
    
    console.log(`偶数数组已保存到文件: ${filename}`);
    console.log('过滤出的偶数:', evenNumbers);
    
    return filename;
}

// 示例用法
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
console.log('原始数组:', numbers);

const evenNumbers = filterEvenNumbers(numbers);
console.log('偶数数组:', evenNumbers);

// 保存到随机命名的文件
saveEvenNumbersToFile(numbers);

// 导出函数以供其他模块使用
module.exports = { filterEvenNumbers, saveEvenNumbersToFile };