#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Perl脚本：解析日志文件并统计错误次数
# 将结果保存到随机命名的.pl文件中

sub generate_random_filename {
    my $length = 10;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    
    return "log_stats_$random_name.pl";
}

sub parse_log_file {
    my ($log_file) = @_;
    
    # 如果没有提供日志文件路径，创建一个示例日志文件
    if (!$log_file || !-f $log_file) {
        print "日志文件不存在，创建示例日志文件...\n";
        $log_file = "/workspace/sample.log";
        create_sample_log($log_file);
    }
    
    open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";
    
    my $total_lines = 0;
    my $error_count = 0;
    my $warning_count = 0;
    my $info_count = 0;
    my %error_types;
    
    while (my $line = <$fh>) {
        chomp $line;
        $total_lines++;
        
        # 统计不同类型的日志
        if ($line =~ /error|ERROR|Error/i) {
            $error_count++;
            # 提取错误类型
            if ($line =~ /(\w+Error|\w+error|\w+ERROR)/i) {
                my $error_type = $1;
                $error_types{$error_type}++;
            } else {
                $error_types{"Generic Error"}++;
            }
        } elsif ($line =~ /warning|WARNING|Warning/i) {
            $warning_count++;
        } elsif ($line =~ /info|INFO|Info/i) {
            $info_count++;
        }
    }
    
    close($fh);
    
    return ($total_lines, $error_count, $warning_count, $info_count, \%error_types);
}

sub create_sample_log {
    my ($filename) = @_;
    
    open(my $fh, '>', $filename) or die "无法创建示例日志文件 '$filename': $!";
    
    print $fh "2023-01-01 10:00:00 INFO Application started\n";
    print $fh "2023-01-01 10:01:23 ERROR Database connection failed\n";
    print $fh "2023-01-01 10:02:15 WARNING Memory usage high\n";
    print $fh "2023-01-01 10:03:01 INFO User login successful\n";
    print $fh "2023-01-01 10:04:45 ERROR File not found error\n";
    print $fh "2023-01-01 10:05:12 INFO Processing data\n";
    print $fh "2023-01-01 10:06:30 ERROR Timeout error occurred\n";
    print $fh "2023-01-01 10:07:22 WARNING Disk space low\n";
    print $fh "2023-01-01 10:08:15 ERROR DatabaseError: Connection timeout\n";
    print $fh "2023-01-01 10:09:05 INFO Task completed\n";
    
    close($fh);
    print "已创建示例日志文件: $filename\n";
}

sub save_stats_to_file {
    my ($filename, $total_lines, $error_count, $warning_count, $info_count, $error_types_ref) = @_;
    
    open(my $fh, '>', $filename) or die "无法创建输出文件 '$filename': $!";
    
    print $fh "#!/usr/bin/perl\n";
    print $fh "# 日志分析统计结果\n";
    print $fh "# 生成时间: " . localtime() . "\n\n";
    
    print $fh "# 统计摘要\n";
    print $fh "our \$total_lines = $total_lines;\n";
    print $fh "our \$error_count = $error_count;\n";
    print $fh "our \$warning_count = $warning_count;\n";
    print $fh "our \$info_count = $info_count;\n\n";
    
    print $fh "# 错误类型统计\n";
    print $fh "our \%error_types = (\n";
    foreach my $error_type (sort keys %$error_types_ref) {
        my $count = $error_types_ref->{$error_type};
        print $fh "    '$error_type' => $count,\n";
    }
    print $fh ");\n\n";
    
    print $fh "# 错误率\n";
    my $error_rate = $total_lines > 0 ? sprintf("%.2f", ($error_count / $total_lines) * 100) : 0;
    print $fh "our \$error_rate = $error_rate; # 错误率百分比\n\n";
    
    print $fh "# 函数：打印统计信息\n";
    print $fh "sub print_stats {\n";
    print $fh "    print \"日志分析统计结果:\\n\";\n";
    print $fh "    print \"总行数: \$total_lines\\n\";\n";
    print $fh "    print \"错误数: \$error_count\\n\";\n";
    print $fh "    print \"警告数: \$warning_count\\n\";\n";
    print $fh "    print \"信息数: \$info_count\\n\";\n";
    print $fh "    print \"错误率: \$error_rate%\\n\";\n";
    print $fh "    print \"\\n错误类型详情:\\n\";\n";
    print $fh "    foreach my \$type (sort keys \%error_types) {\n";
    print $fh "        print \"  \$type: \$error_types{\$type}\\n\";\n";
    print $fh "    }\n";
    print $fh "}\n\n";
    
    print $fh "# 调用打印函数\n";
    print $fh "print_stats() if __FILE__ eq \$0;\n";
    
    close($fh);
    
    print "统计结果已保存到: $filename\n";
}

# 主程序
print "Perl日志解析器\n";
print "==============\n";

# 获取命令行参数（日志文件路径）
my $log_file = $ARGV[0];

# 解析日志文件
my ($total_lines, $error_count, $warning_count, $info_count, $error_types_ref) = parse_log_file($log_file);

# 显示统计结果
print "总行数: $total_lines\n";
print "错误数: $error_count\n";
print "警告数: $warning_count\n";
print "信息数: $info_count\n";

print "\n错误类型详情:\n";
foreach my $error_type (sort keys %$error_types_ref) {
    print "  $error_type: $error_types_ref->{$error_type}\n";
}

# 生成随机文件名并保存结果
my $output_filename = generate_random_filename();
save_stats_to_file("/workspace/$output_filename", $total_lines, $error_count, $warning_count, $info_count, $error_types_ref);

print "\n脚本执行完成！\n";