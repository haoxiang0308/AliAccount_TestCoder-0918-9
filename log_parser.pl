#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 函数：生成随机文件名
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
}

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径> [错误模式]\n";
    print "例如: $0 /path/to/logfile.log\n";
    print "      $0 /path/to/logfile.log ERROR\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $error_pattern = $ARGV[1] || 'error|ERROR|Error|failed|FAILED|Failed'; # 默认错误模式

# 检查日志文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在!\n";
    exit 1;
}

# 打开并读取日志文件
open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";

my $error_count = 0;
my @error_lines = ();

# 逐行读取日志文件
while (my $line = <$fh>) {
    chomp $line;
    # 检查是否包含错误模式
    if ($line =~ /$error_pattern/i) {
        $error_count++;
        push @error_lines, $line;
    }
}

close($fh);

print "日志文件: $log_file\n";
print "错误模式: $error_pattern\n";
print "发现错误数量: $error_count\n";

# 生成随机文件名
my $random_filename = generate_random_filename();
print "将结果保存到: $random_filename\n";

# 创建包含统计结果的Perl脚本
open(my $out_fh, '>', $random_filename) or die "无法创建输出文件 '$random_filename': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# 日志错误统计结果\n";
print $out_fh "# 生成时间: " . localtime() . "\n";
print $out_fh "# 源日志文件: $log_file\n";
print $out_fh "# 错误模式: $error_pattern\n";
print $out_fh "# 错误总数: $error_count\n\n";

print $out_fh "# 错误详情:\n";
print $out_fh "my \@error_details = (\n";
foreach my $error_line (@error_lines) {
    # 转义特殊字符
    $error_line =~ s/\\/\\\\/g;
    $error_line =~ s/"/\\"/g;
    print $out_fh "    \"$error_line\",\n";
}
print $out_fh ");\n\n";

print $out_fh "# 打印错误统计\n";
print $out_fh "print \"日志文件: $log_file\\n\";\n";
print $out_fh "print \"错误总数: $error_count\\n\";\n";
print $out_fh "print \"错误详情:\\n\";\n";
print $out_fh "foreach my \$error (\@error_details) {\n";
print $out_fh "    print \"  \$error\\n\";\n";
print $out_fh "}\n";

close($out_fh);

print "脚本已成功保存到: $random_filename\n";

# 如果需要，可以输出部分错误详情
if (@error_lines > 0) {
    print "\n前5个错误示例:\n";
    my $count = 0;
    foreach my $error (@error_lines) {
        last if $count >= 5;
        print "  $error\n";
        $count++;
    }
    print "... (共 $error_count 个错误)\n" if @error_lines > 5;
} else {
    print "日志文件中未发现错误。\n";
}