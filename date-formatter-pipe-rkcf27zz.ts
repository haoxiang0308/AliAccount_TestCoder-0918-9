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
    
    // Check if the date is valid
    if (isNaN(date.getTime())) {
      return '';
    }

    // Default format if none is provided
    if (!format) {
      format = 'yyyy-MM-dd';
    }

    // Format options mapping
    const options: any = {
      'yyyy': date.getFullYear(),
      'MM': String(date.getMonth() + 1).padStart(2, '0'),
      'dd': String(date.getDate()).padStart(2, '0'),
      'HH': String(date.getHours()).padStart(2, '0'),
      'mm': String(date.getMinutes()).padStart(2, '0'),
      'ss': String(date.getSeconds()).padStart(2, '0'),
      'MMM': this.getMonthName(date.getMonth()),
      'EEEE': this.getDayName(date.getDay())
    };

    // Replace format string with actual values
    let formattedDate = format;
    for (const [key, val] of Object.entries(options)) {
      formattedDate = formattedDate.replace(new RegExp(key, 'g'), val as string);
    }

    return formattedDate;
  }

  private getMonthName(month: number): string {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return months[month];
  }

  private getDayName(day: number): string {
    const days = [
      'Sunday', 'Monday', 'Tuesday', 'Wednesday',
      'Thursday', 'Friday', 'Saturday'
    ];
    return days[day];
  }
}