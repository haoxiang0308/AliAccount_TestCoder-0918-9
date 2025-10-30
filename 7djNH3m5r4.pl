#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Perl脚本：解析日志文件并统计错误次数

sub parse_log_file {
    my ($log_file) = @_;
    
    # 检查日志文件是否存在
    unless (-e $log_file) {
        print "错误: 日志文件 '$log_file' 不存在!\n";
        return;
    }
    
    open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";
    
    my $error_count = 0;
    my @error_lines = ();
    
    while (my $line = <$fh>) {
        chomp $line;
        
        # 检查行中是否包含错误相关的关键词
        if ($line =~ /error|ERROR|Error|exception|EXCEPTION|Exception|fail|FAIL|Fail/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close($fh);
    
    print "总共发现 $error_count 个错误/异常/失败条目\n";
    
    # 创建随机命名的输出文件
    my $random_name = generate_random_name();
    my $output_file = "${random_name}.pl";
    
    open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";
    
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "# 统计结果 - 从日志文件 '$log_file' 解析\n";
    print $out_fh "# 错误总数: $error_count\n";
    print $out_fh "\n";
    print $out_fh "# 错误详情:\n";
    
    for my $i (0 .. $#error_lines) {
        print $out_fh "# " . ($i + 1) . ": " . $error_lines[$i] . "\n";
    }
    
    close($out_fh);
    
    print "统计结果已保存到: $output_file\n";
}

# 生成随机文件名
sub generate_random_name {
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $name = '';
    for (1..10) {
        $name .= $chars[rand @chars];
    }
    return $name;
}

# 主程序
if (@ARGV < 1) {
    print "用法: $0 <log_file>\n";
    print "示例: $0 /path/to/your/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];
parse_log_file($log_file);