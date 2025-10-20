#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Generate a random filename for the output script
my $random_name = "log_parser_" . int(rand(1000000)) . ".pl";

# Create the Perl script to parse log files and count errors
open(my $fh, '>', $random_name) or die "Could not open file '$random_name' $!";

print $fh <<'EOF';
#!/usr/bin/perl
use strict;
use warnings;

# Function to count errors in a log file
sub count_errors {
    my ($log_file) = @_;
    my $error_count = 0;
    my @error_lines = ();

    # Check if log file exists
    unless (-e $log_file) {
        print "Error: Log file '$log_file' does not exist!\n";
        return (0, []);
    }

    open(my $fh, '<', $log_file) or die "Could not open log file '$log_file' $!";

    while (my $line = <$fh>) {
        chomp $line;
        # Look for common error patterns in the log line
        if ($line =~ /ERROR|Error|error|FATAL|Fatal|CRITICAL|Critical|EXCEPTION|Exception|exception|FAILED|Failed|failed/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }

    close($fh);
    return ($error_count, \@error_lines);
}

# Main script
if (@ARGV < 1) {
    print "Usage: $0 <log_file> [output_file]\n";
    print "Example: $0 /path/to/app.log\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $output_file = $ARGV[1] || "error_summary.txt";

my ($count, $errors) = count_errors($log_file);

print "Total errors found: $count\n";

# Write the results to output file
open(my $out_fh, '>', $output_file) or die "Could not open output file '$output_file' $!";

print $out_fh "Log File: $log_file\n";
print $out_fh "Total Errors Found: $count\n";
print $out_fh "========================================\n";

for my $i (0..$#$errors) {
    print $out_fh "Error " . ($i+1) . ": " . $errors->[$i] . "\n";
}

print $out_fh "\nAnalysis completed on: " . localtime() . "\n";

close($out_fh);

print "Error details saved to: $output_file\n";

# Additional functionality: count specific error types
sub count_error_types {
    my ($log_file) = @_;
    my %error_types = (
        'ERROR' => 0,
        'FATAL' => 0,
        'EXCEPTION' => 0,
        'CRITICAL' => 0,
        'WARNING' => 0
    );

    open(my $fh, '<', $log_file) or die "Could not open log file '$log_file' $!";
    
    while (my $line = <$fh>) {
        if ($line =~ /ERROR/i) { $error_types{'ERROR'}++; }
        if ($line =~ /FATAL/i) { $error_types{'FATAL'}++; }
        if ($line =~ /EXCEPTION/i) { $error_types{'EXCEPTION'}++; }
        if ($line =~ /CRITICAL/i) { $error_types{'CRITICAL'}++; }
        if ($line =~ /WARNING/i) { $error_types{'WARNING'}++; }
    }
    
    close($fh);
    
    print "\nDetailed Error Breakdown:\n";
    for my $type (sort keys %error_types) {
        print "$type: $error_types{$type}\n" if $error_types{$type} > 0;
    }
}

# Run detailed analysis
count_error_types($log_file);
EOF

close($fh);

print "Log parser script has been created: $random_name\n";
print "The script will parse log files and count error occurrences.\n";
print "To use it: perl $random_name <path_to_log_file>\n";