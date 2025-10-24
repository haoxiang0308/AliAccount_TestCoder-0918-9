#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 生成随机文件名
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    $random_name .= $chars[rand @chars] for 1..$length;
    return $random_name . '.pl';
}

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径> [错误模式]\n";
    print "示例: $0 /var/log/app.log\n";
    print "示例: $0 /var/log/app.log 'ERROR'\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $error_pattern = $ARGV[1] || 'error|Error|ERROR|failed|Failed|FAILED|critical|Critical|CRITICAL';

# 检查日志文件是否存在
if (!-e $log_file) {
    die "错误: 日志文件 '$log_file' 不存在!\n";
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";

my $error_count = 0;
my @error_lines = ();

# 读取并统计错误
while (my $line = <$fh>) {
    chomp $line;
    if ($line =~ /$error_pattern/i) {
        $error_count++;
        push @error_lines, $line;
    }
}

close($fh);

# 输出结果
print "在日志文件 '$log_file' 中找到 $error_count 个错误匹配项\n";

# 生成随机文件名
my $random_filename = generate_random_filename();
print "将结果保存到: $random_filename\n";

# 创建结果文件
open(my $output_fh, '>', $random_filename) or die "无法创建输出文件 '$random_filename': $!";

print $output_fh "#!/usr/bin/perl\n";
print $output_fh "use strict;\n";
print $output_fh "use warnings;\n\n";

print $output_fh "# 统计结果来自日志文件: $log_file\n";
print $output_fh "# 错误模式: $error_pattern\n";
print $output_fh "# 错误数量: $error_count\n\n";

print $output_fh "# 错误行内容:\n";
for my $i (0..$#error_lines) {
    print $output_fh "# $i: $error_lines[$i]\n";
}

print $output_fh "\n# 可以根据需要进一步处理这些数据\n";

close($output_fh);

print "脚本已成功创建并保存到 $random_filename\n";