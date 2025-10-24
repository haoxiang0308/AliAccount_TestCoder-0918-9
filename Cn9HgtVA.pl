#!/usr/bin/perl
use strict;
use warnings;

# 统计结果来自日志文件: /workspace/test.log
# 错误模式: error|Error|ERROR|failed|Failed|FAILED|critical|Critical|CRITICAL
# 错误数量: 4

# 错误行内容:
# 0: 2023-10-01 10:01:23 ERROR Database connection failed
# 1: 2023-10-01 10:04:30 ERROR Failed to process request
# 2: 2023-10-01 10:06:15 CRITICAL System overload
# 3: 2023-10-01 10:07:22 ERROR Authentication failed

# 可以根据需要进一步处理这些数据
