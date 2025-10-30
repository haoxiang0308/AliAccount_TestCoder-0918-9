/**
 * 过滤数组中的偶数并保存到随机命名的文件中
 * @param {number[]} array - 要过滤的数字数组
 * @param {string} [directory='/workspace'] - 保存文件的目录
 * @returns {string} - 生成的文件名
 */
function filterEvenNumbersAndSave(array, directory = '/workspace') {
  // 过滤出偶数
  const evenNumbers = array.filter(num => num % 2 === 0);
  
  // 生成随机文件名
  const randomFileName = `even_numbers_${Math.floor(Math.random() * 1000000)}.json`;
  const filePath = `${directory}/${randomFileName}`;
  
  // 将偶数数组转换为JSON字符串
  const jsonData = JSON.stringify(evenNumbers, null, 2);
  
  // 使用Node.js的fs模块写入文件
  const fs = require('fs');
  fs.writeFileSync(filePath, jsonData);
  
  console.log(`偶数已过滤并保存到文件: ${filePath}`);
  console.log(`过滤出的偶数:`, evenNumbers);
  
  return randomFileName;
}

// 示例使用
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
const savedFileName = filterEvenNumbersAndSave(numbers);

module.exports = { filterEvenNumbersAndSave };