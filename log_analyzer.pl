#!/usr/bin/perl
use strict;
use warnings;

# Log Analyzer - 统计日志文件中的错误次数

my $logfile = $ARGV[0];

if (!$logfile) {
    print "用法: perl $0 <日志文件路径>\n";
    exit 1;
}

if (!-f $logfile) {
    print "错误: 文件 '$logfile' 不存在\n";
    exit 1;
}

my $error_count = 0;
my %error_types;
my @error_lines;

# 读取并分析日志文件
open(my $fh, '<', $logfile) or die "无法打开文件 '$logfile': $!\n";

while (my $line = <$fh>) {
    # 检测常见的错误关键字（不区分大小写）
    if ($line =~ /error/i || $line =~ /ERROR/i || $line =~ /err/i || $line =~ /FAIL/i || $line =~ /fail/i) {
        $error_count++;
        
        # 提取错误类型
        if ($line =~ /(\w*error\w*)/i) {
            my $error_type = lc($1);
            $error_types{$error_type}++;
        } elsif ($line =~ /(\w*fail\w*)/i) {
            my $error_type = lc($1);
            $error_types{$error_type}++;
        }
        
        # 保存错误行（最多保存100条）
        if (scalar(@error_lines) < 100) {
            chomp($line);
            push @error_lines, $line;
        }
    }
}

close($fh);

# 输出统计结果
print "=" x 60 . "\n";
print "日志分析报告\n";
print "=" x 60 . "\n";
print "日志文件: $logfile\n";
print "分析时间: " . localtime() . "\n";
print "-" x 60 . "\n";
print "总错误次数: $error_count\n";
print "-" x 60 . "\n";

if (scalar(%error_types) > 0) {
    print "错误类型分布:\n";
    print "-" x 60 . "\n";
    foreach my $type (sort { $error_types{$b} <=> $error_types{$a} } keys %error_types) {
        printf "  %-20s : %d 次\n", $type, $error_types{$type};
    }
    print "-" x 60 . "\n";
}

# 如果错误行较少，全部输出；否则只输出前20条
if ($error_count <= 20) {
    print "错误详情:\n";
    print "-" x 60 . "\n";
    for (my $i = 0; $i < scalar(@error_lines); $i++) {
        print "[$i+1] $error_lines[$i]\n";
    }
} else {
    print "错误详情（前20条）:\n";
    print "-" x 60 . "\n";
    for (my $i = 0; $i < 20; $i++) {
        print "[$i+1] $error_lines[$i]\n";
    }
    print "...\n";
    print "（共 $error_count 条错误，此处仅显示前20条）\n";
}
print "=" x 60 . "\n";

# 保存统计结果到文件
my $output_file = "log_analysis_result_" . time() . ".txt";
open(my $out_fh, '>', $output_file) or warn "无法创建结果文件: $!\n";

if ($out_fh) {
    print $out_fh "日志分析报告\n";
    print $out_fh "=" x 60 . "\n";
    print $out_fh "日志文件: $logfile\n";
    print $out_fh "分析时间: " . localtime() . "\n";
    print $out_fh "-" x 60 . "\n";
    print $out_fh "总错误次数: $error_count\n";
    print $out_fh "-" x 60 . "\n";
    
    if (scalar(%error_types) > 0) {
        print $out_fh "错误类型分布:\n";
        print $out_fh "-" x 60 . "\n";
        foreach my $type (sort { $error_types{$b} <=> $error_types{$a} } keys %error_types) {
            printf $out_fh "  %-20s : %d 次\n", $type, $error_types{$type};
        }
        print $out_fh "-" x 60 . "\n";
    }
    
    print $out_fh "\n错误详情:\n";
    print $out_fh "-" x 60 . "\n";
    for (my $i = 0; $i < scalar(@error_lines); $i++) {
        print $out_fh "[$i+1] $error_lines[$i]\n";
    }
    close($out_fh);
    print "结果已保存到: $output_file\n";
}
