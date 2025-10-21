#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    $random_name .= $chars[rand @chars] for 1..$length;
    return $random_name . '.pl';
}

# Function to count errors in log file
sub count_errors_in_log {
    my ($log_file) = @_;
    my $error_count = 0;
    
    open(my $fh, '<', $log_file) or die "Cannot open log file '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        # Look for common error patterns (case insensitive)
        if ($line =~ /error|exception|fatal|critical|fail/i) {
            $error_count++;
        }
    }
    
    close($fh);
    return $error_count;
}

# Main script
print "Log Error Counter\n";
print "==================\n";

# Get log file from command line argument or use default
my $log_file = $ARGV[0] || '/workspace/sample.log';

# Check if log file exists, create a sample if it doesn't
if (!-e $log_file) {
    print "Log file '$log_file' not found. Creating a sample log file...\n";
    create_sample_log($log_file);
}

# Count errors in the log file
my $error_count = count_errors_in_log($log_file);

print "Total errors found in '$log_file': $error_count\n";

# Generate a random filename for the output script
my $output_file = generate_random_filename();

# Write the results to the random-named Perl script
open(my $out_fh, '>', $output_file) or die "Cannot create output file '$output_file': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";
print $out_fh "# Generated script containing error count from log file\n";
print $out_fh "# Log file: $log_file\n";
print $out_fh "# Error count: $error_count\n\n";
print $out_fh "print \"Log analysis results:\\n\";\n";
print $out_fh "print \"Log file: $log_file\\n\";\n";
print $out_fh "print \"Total errors found: $error_count\\n\";\n";

close($out_fh);

print "Results saved to: $output_file\n";

# Function to create a sample log file for demonstration
sub create_sample_log {
    my ($filename) = @_;
    open(my $fh, '>', $filename) or die "Cannot create sample log file: $!";
    
    print $fh "2023-10-21 10:00:01 INFO Application started\n";
    print $fh "2023-10-21 10:00:05 DEBUG Processing request\n";
    print $fh "2023-10-21 10:00:10 ERROR Database connection failed\n";
    print $fh "2023-10-21 10:00:15 INFO Retrying connection\n";
    print $fh "2023-10-21 10:00:20 ERROR Connection timeout\n";
    print $fh "2023-10-21 10:00:25 DEBUG Error handling routine\n";
    print $fh "2023-10-21 10:00:30 FATAL System failure\n";
    print $fh "2023-10-21 10:00:35 ERROR Failed to initialize module\n";
    print $fh "2023-10-21 10:00:40 INFO Application shutdown\n";
    
    close($fh);
    print "Sample log file created: $filename\n";
}