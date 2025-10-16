const fs = require('fs');
const path = require('path');

/**
 * 过滤数组中的偶数并保存到随机命名的文件中
 * @param {number[]} array - 输入的数字数组
 * @param {string} [outputDir='./'] - 输出目录，默认为当前目录
 * @returns {string} - 生成的文件路径
 */
function filterEvenNumbersAndSave(array, outputDir = './') {
  // 验证输入参数
  if (!Array.isArray(array)) {
    throw new Error('第一个参数必须是数组');
  }
  
  // 过滤出偶数
  const evenNumbers = array.filter(num => {
    // 检查是否为数字
    if (typeof num !== 'number' || isNaN(num)) {
      console.warn(`警告: 数组中包含非数字值 "${num}"，已跳过`);
      return false;
    }
    return num % 2 === 0;
  });
  
  // 生成随机文件名
  const randomFileName = `even_numbers_${Date.now()}_${Math.floor(Math.random() * 10000)}.json`;
  const filePath = path.join(outputDir, randomFileName);
  
  try {
    // 将偶数数组保存到文件
    fs.writeFileSync(filePath, JSON.stringify(evenNumbers, null, 2));
    
    console.log(`✅ 偶数数组已保存到文件: ${filePath}`);
    console.log(`📊 原数组: [${array.join(', ')}]`);
    console.log(`🔢 偶数数组: [${evenNumbers.join(', ')}]`);
    console.log(`📈 原数组长度: ${array.length}, 偶数数量: ${evenNumbers.length}`);
    
    return filePath;
  } catch (error) {
    console.error(`❌ 保存文件时发生错误: ${error.message}`);
    throw error;
  }
}

// 示例用法
console.log('=== JavaScript偶数过滤器演示 ===\n');

// 示例1: 基本用法
console.log('示例1: 基本用法');
const testArray1 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
const savedFilePath1 = filterEvenNumbersAndSave(testArray1);
console.log('');

// 示例2: 包含负数和零
console.log('示例2: 包含负数和零');
const testArray2 = [-4, -3, -2, -1, 0, 1, 2, 3, 4];
const savedFilePath2 = filterEvenNumbersAndSave(testArray2);
console.log('');

// 示例3: 包含非数字值
console.log('示例3: 包含非数字值的数组');
const testArray3 = [1, 2, 'hello', 4, null, 6, undefined, 8, true, 10];
const savedFilePath3 = filterEvenNumbersAndSave(testArray3);
console.log('');

// 示例4: 空数组
console.log('示例4: 空数组');
const testArray4 = [];
const savedFilePath4 = filterEvenNumbersAndSave(testArray4);
console.log('');

// 导出函数以供其他模块使用
module.exports = { filterEvenNumbersAndSave };