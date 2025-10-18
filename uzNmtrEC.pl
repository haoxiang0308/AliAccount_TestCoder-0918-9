#!/usr/bin/perl
# 日志错误统计结果
# 生成时间: Sat Oct 18 13:41:20 2025
# 源日志文件: /workspace/test.log
# 错误模式: error|ERROR|Error|failed|FAILED|Failed
# 错误总数: 4

# 错误详情:
my @error_details = (
    "2023-10-01 10:00:10 ERROR Failed to connect to database",
    "2023-10-01 10:00:20 ERROR Connection timeout",
    "2023-10-01 10:00:30 ERROR Failed to process request",
    "2023-10-01 10:00:40 ERROR Internal server error",
);

# 打印错误统计
print "日志文件: /workspace/test.log\n";
print "错误总数: 4\n";
print "错误详情:\n";
foreach my $error (@error_details) {
    print "  $error\n";
}
