#!/usr/bin/perl
use strict;
use warnings;

# 日志解析结果统计
# 源日志文件: /workspace/test.log
# 解析时间: Sat Oct 18 20:02:57 2025

# 错误统计结果
my $total_errors = 4;
my @error_details = (
    "2023-06-15 10:31:22 ERROR Database connection failed",
    "2023-06-15 10:33:05 ERROR Failed to process request",
    "2023-06-15 10:34:20 CRITICAL System exception occurred",
    "2023-06-15 10:36:15 ERROR Connection timeout",
);

# 打印结果
print "日志文件: /workspace/test.log\n";
print "总错误数: $total_errors\n";
print "错误详情:\n";
foreach my $error (@error_details) {
    print "  $error\n";
}
