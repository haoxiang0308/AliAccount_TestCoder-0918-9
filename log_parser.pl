#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 生成随机文件名
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
}

# 解析日志文件并统计错误
sub parse_log_file {
    my ($log_file) = @_;
    
    unless (-e $log_file) {
        die "日志文件 $log_file 不存在！\n";
    }
    
    open(my $fh, '<', $log_file) or die "无法打开日志文件 $log_file: $!";
    
    my $error_count = 0;
    my @error_lines = ();
    
    while (my $line = <$fh>) {
        chomp $line;
        # 检查是否包含错误关键词（可根据需要调整）
        if ($line =~ /error|Error|ERROR|failed|Failed|FAILED|exception|Exception|EXCEPTION|critical|Critical|CRITICAL/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close($fh);
    
    return ($error_count, \@error_lines);
}

# 主程序
print "日志文件错误统计解析器\n";
print "========================\n";

# 获取用户输入的日志文件路径
print "请输入要解析的日志文件路径: ";
chomp(my $log_file = <STDIN>);

# 解析日志文件
my ($error_count, $error_lines) = parse_log_file($log_file);

# 显示统计结果
print "\n统计结果:\n";
print "总错误数: $error_count\n";
print "错误详情:\n";
foreach my $line (@$error_lines) {
    print "  $line\n";
}

# 生成随机文件名并保存结果
my $random_filename = generate_random_filename();
print "\n将结果保存到随机命名的Perl脚本: $random_filename\n";

open(my $out_fh, '>', $random_filename) or die "无法创建输出文件 $random_filename: $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";

print $out_fh "# 日志解析结果统计\n";
print $out_fh "# 源日志文件: $log_file\n";
print $out_fh "# 解析时间: " . localtime() . "\n\n";

print $out_fh "# 错误统计结果\n";
print $out_fh "my \$total_errors = $error_count;\n";
print $out_fh "my \@error_details = (\n";
foreach my $line (@$error_lines) {
    print $out_fh "    \"" . escape_string($line) . "\",\n";
}
print $out_fh ");\n\n";

print $out_fh "# 打印结果\n";
print $out_fh "print \"日志文件: $log_file\\n\";\n";
print $out_fh "print \"总错误数: \$total_errors\\n\";\n";
print $out_fh 'print "错误详情:\n";' . "\n";
print $out_fh 'foreach my $error (@error_details) {' . "\n";
print $out_fh '    print "  $error\n";' . "\n";
print $out_fh '}' . "\n";

close($out_fh);

print "\n结果已保存到: $random_filename\n";

# 辅助函数：转义字符串中的特殊字符
sub escape_string {
    my $str = shift;
    $str =~ s/\\/\\\\/g;  # 转义反斜杠
    $str =~ s/"/\\"/g;    # 转义双引号
    $str =~ s/@/\\@/g;    # 转义@符号，防止被解释为数组
    return $str;
}