#!/usr/bin/perl
# 日志分析统计结果
# 生成时间: Sat Oct 18 08:41:01 2025

# 统计摘要
our $total_lines = 5;
our $error_count = 3;
our $warning_count = 1;
our $info_count = 1;

# 错误类型统计
our %error_types = (
    'Generic Error' => 3,
);

# 错误率
our $error_rate = 60.00; # 错误率百分比

# 函数：打印统计信息
sub print_stats {
    print "日志分析统计结果:\n";
    print "总行数: $total_lines\n";
    print "错误数: $error_count\n";
    print "警告数: $warning_count\n";
    print "信息数: $info_count\n";
    print "错误率: $error_rate%\n";
    print "\n错误类型详情:\n";
    foreach my $type (sort keys %error_types) {
        print "  $type: $error_types{$type}\n";
    }
}

# 调用打印函数
print_stats() if __FILE__ eq $0;
