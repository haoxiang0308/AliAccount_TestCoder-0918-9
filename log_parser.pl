#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 生成随机文件名的函数
sub generate_random_name {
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
    print "例如: $0 /var/log/app.log\n";
    print "例如: $0 /var/log/app.log 'ERROR'\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $error_pattern = $ARGV[1] || 'error|Error|ERROR|failed|Failed|FAILED';

# 检查日志文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";

my $error_count = 0;
my @error_lines = ();

# 逐行读取并统计错误
while (my $line = <$fh>) {
    chomp $line;
    # 检查行中是否包含错误模式（不区分大小写）
    if ($line =~ /$error_pattern/i) {
        $error_count++;
        push @error_lines, $line;
    }
}

close($fh);

# 输出统计结果
print "日志文件: $log_file\n";
print "错误模式: $error_pattern\n";
print "错误总数: $error_count\n";

if (@error_lines > 0) {
    print "\n错误详情:\n";
    for my $i (0..$#error_lines) {
        print (($i+1) . ": $error_lines[$i]" . "\n");
    }
} else {
    print "\n未找到匹配的错误行。\n";
}

# 生成随机命名的脚本文件
my $random_script_name = generate_random_name();
my $script_path = "./$random_script_name";

# 创建包含相同功能的脚本内容
my $script_content = <<'EOF';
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
EOF

# 保存脚本到随机命名的文件
open(my $out_fh, '>', $script_path) or die "无法创建文件 '$script_path': $!";
print $out_fh $script_content;
close($out_fh);

print "\n已创建随机命名的脚本文件: $script_path\n";
print "该脚本可以独立运行，用于统计日志中的错误数量\n";

# 给脚本添加执行权限
chmod 0755, $script_path;