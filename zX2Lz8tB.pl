#!/usr/bin/perl
use strict;
use warnings;

# 错误统计脚本
# 此脚本用于解析日志文件中的错误

sub count_errors {
    my ($log_file, $pattern) = @_;
    $pattern ||= 'error|Error|ERROR|failed|Failed|FAILED';
    
    open(my $fh, '<', $log_file) or die "无法打开文件 '\$log_file': \$!";
    
    my $count = 0;
    while (my $line = <$fh>) {
        chomp $line;
        if ($line =~ /$pattern/i) {
            $count++;
        }
    }
    
    close($fh);
    return $count;
}

# 主程序
if (@ARGV < 1) {
    print "用法: \$0 <日志文件路径> [错误模式]\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $error_pattern = $ARGV[1];
my $error_count = count_errors($log_file, $error_pattern);

print "文件: $log_file\n";
print "错误数量: $error_count\n";

if (defined $error_pattern) {
    print "模式: $error_pattern\n";
} else {
    print "默认模式: error|Error|ERROR|failed|Failed|FAILED\n";
}
