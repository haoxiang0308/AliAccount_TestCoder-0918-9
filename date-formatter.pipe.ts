import { Pipe, PipeTransform } from '@angular/core';

@Pipe({
  name: 'dateFormatter'
})
export class DateFormatterPipe implements PipeTransform {
  transform(value: any, format?: string): string {
    if (!value) {
      return '';
    }

    const date = new Date(value);
    
    // 检查日期是否有效
    if (isNaN(date.getTime())) {
      return 'Invalid Date';
    }

    // 默认格式
    if (!format) {
      format = 'yyyy-MM-dd';
    }

    // 定义格式化选项
    const options: { [key: string]: any } = {
      'yyyy': date.getFullYear(),
      'MM': String(date.getMonth() + 1).padStart(2, '0'),
      'dd': String(date.getDate()).padStart(2, '0'),
      'HH': String(date.getHours()).padStart(2, '0'),
      'mm': String(date.getMinutes()).padStart(2, '0'),
      'ss': String(date.getSeconds()).padStart(2, '0'),
      'HH:mm': `${String(date.getHours()).padStart(2, '0')}:${String(date.getMinutes()).padStart(2, '0')}`,
      'MM-dd': `${String(date.getMonth() + 1).padStart(2, '0')}-${String(date.getDate()).padStart(2, '0')}`,
      'yyyy-MM-dd': `${date.getFullYear()}-${String(date.getMonth() + 1).padStart(2, '0')}-${String(date.getDate()).padStart(2, '0')}`,
      'yyyy-MM-dd HH:mm': `${date.getFullYear()}-${String(date.getMonth() + 1).padStart(2, '0')}-${String(date.getDate()).padStart(2, '0')} ${String(date.getHours()).padStart(2, '0')}:${String(date.getMinutes()).padStart(2, '0')}`,
      'MM/dd/yyyy': `${String(date.getMonth() + 1).padStart(2, '0')}/${String(date.getDate()).padStart(2, '0')}/${date.getFullYear()}`,
      'dd/MM/yyyy': `${String(date.getDate()).padStart(2, '0')}/${String(date.getMonth() + 1).padStart(2, '0')}/${date.getFullYear()}`
    };

    // 如果提供了预定义格式，则直接返回
    if (options[format]) {
      return options[format];
    }

    // 如果提供了自定义格式，则替换占位符
    let formattedDate = format;
    for (const [placeholder, replacement] of Object.entries(options)) {
      if (placeholder.length > 1) { // 只替换复合格式，避免单字符干扰
        formattedDate = formattedDate.replace(new RegExp(placeholder, 'g'), replacement);
      }
    }

    return formattedDate;
  }
}