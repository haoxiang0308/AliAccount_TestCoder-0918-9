#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..$length) {
        $random_string .= $chars[rand @chars];
    }
    return "log_parser_$random_string.pl";
}

# Function to count errors in a log file
sub count_errors {
    my ($log_file) = @_;
    my %error_counts = ();
    my $total_errors = 0;
    
    open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        # Look for lines containing ERROR
        if ($line =~ /ERROR/) {
            # Extract the specific error message after "ERROR"
            if ($line =~ /\bERROR\b\s+(.+)/) {
                my $error_msg = $1;
                $error_counts{$error_msg}++;
                $total_errors++;
            } else {
                # If no specific message, just count as generic error
                $error_counts{"Generic ERROR"}++;
                $total_errors++;
            }
        }
    }
    
    close($fh);
    
    return (\%error_counts, $total_errors);
}

# Main script
print "Log File Error Counter\n";
print "======================\n";

# Get log file from command line argument or use default
my $log_file = $ARGV[0] || 'test.log';

if (!-e $log_file) {
    print "Log file '$log_file' not found. Using default: test.log\n";
    $log_file = 'test.log';
    
    # Create a sample log if default doesn't exist
    if (!-e $log_file) {
        open(my $fh, '>', $log_file) or die "Could not create sample log file: $!";
        print $fh "2023-10-01 10:00:01 INFO Application started\n";
        print $fh "2023-10-01 10:00:05 ERROR Database connection failed\n";
        print $fh "2023-10-01 10:00:10 INFO User login successful\n";
        print $fh "2023-10-01 10:00:15 ERROR Invalid user credentials\n";
        print $fh "2023-10-01 10:00:20 INFO Processing request\n";
        print $fh "2023-10-01 10:00:25 ERROR File not found\n";
        print $fh "2023-10-01 10:00:30 ERROR Database connection failed\n";
        print $fh "2023-10-01 10:00:35 INFO Request completed\n";
        print $fh "2023-10-01 10:00:40 ERROR Invalid user credentials\n";
        close($fh);
        print "Created sample log file: $log_file\n";
    }
}

my ($error_counts_ref, $total_errors) = count_errors($log_file);
my %error_counts = %$error_counts_ref;

print "\nError count results for log file: $log_file\n";
print "Total errors found: $total_errors\n\n";

# Print error counts
foreach my $error_msg (sort keys %error_counts) {
    print sprintf("  %-30s: %d\n", $error_msg, $error_counts{$error_msg});
}

print "\n";

# Save this script to a randomly named file
my $random_filename = generate_random_filename();
open(my $out_fh, '>', $random_filename) or die "Could not create output file '$random_filename': $!";
open(my $in_fh, '<', __FILE__) or die "Could not read current script: $!";

while (my $line = <$in_fh>) {
    print $out_fh $line;
}

close($in_fh);
close($out_fh);

print "This script has been saved to a new file: $random_filename\n";

# Additional features
print "\nAdditional options:\n";
print "  - Run with a specific log file: perl $random_filename your_log_file.log\n";
print "  - The script will continue to save itself with a new random name each time it runs\n";