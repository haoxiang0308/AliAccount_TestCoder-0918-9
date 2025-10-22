#!/usr/bin/perl
# Log Analysis Results
# Generated from log file: sample.log
# Error pattern used: error|Error|ERROR|failed|Failed|FAILED|exception|Exception|EXCEPTION

# Total errors found: 6

# Error lines:
# 2023-10-22 10:00:03 ERROR Database connection failed
# 2023-10-22 10:00:05 ERROR Invalid credentials
# 2023-10-22 10:00:07 ERROR Timeout occurred
# 2023-10-22 10:00:10 ERROR Exception in module
# 2023-10-22 10:00:11 DEBUG Error handled
# 2023-10-22 10:00:12 ERROR Failed to process data

# Summary
my $total_errors = 6;
my $source_log = 'sample.log';
my $error_pattern = 'error|Error|ERROR|failed|Failed|FAILED|exception|Exception|EXCEPTION';

# Array of error lines
my @error_lines = (
    "2023-10-22 10:00:03 ERROR Database connection failed",
    "2023-10-22 10:00:05 ERROR Invalid credentials",
    "2023-10-22 10:00:07 ERROR Timeout occurred",
    "2023-10-22 10:00:10 ERROR Exception in module",
    "2023-10-22 10:00:11 DEBUG Error handled",
    "2023-10-22 10:00:12 ERROR Failed to process data",
);

# Function to escape special characters in strings
sub escape_string {
    my $str = shift;
    $str =~ s/\/\\/g;  # Escape backslashes
    $str =~ s/"/\"/g;  # Escape quotes
    return $str;
}


1; # End of script
