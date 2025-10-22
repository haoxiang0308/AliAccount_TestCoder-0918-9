#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    my $filename = '';
    for (1..10) {
        $filename .= substr($chars, rand(length($chars)), 1);
    }
    return $filename . ".pl";
}

# Function to escape special characters in strings
sub escape_string {
    my $str = shift;
    $str =~ s/\\/\\\\/g;  # Escape backslashes
    $str =~ s/\"/\\\"/g;      # Escape quotes
    return $str;
}

# Check if log file is provided as argument
if (@ARGV < 1) {
    print "Usage: $0 <log_file> [error_pattern]\n";
    print "Example: $0 /path/to/logfile.log\n";
    print "         $0 /path/to/logfile.log 'ERROR'\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $error_pattern = $ARGV[1] || 'error|Error|ERROR|failed|Failed|FAILED|exception|Exception|EXCEPTION';

# Check if log file exists
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Open and read the log file
open(my $fh, '<', $log_file) or die "Cannot open file '$log_file': $!";

my $error_count = 0;
my @error_lines = ();

# Process each line in the log file
while (my $line = <$fh>) {
    chomp $line;
    # Check if the line matches the error pattern (case insensitive)
    if ($line =~ /($error_pattern)/i) {
        $error_count++;
        push @error_lines, $line;
    }
}

close($fh);

# Generate a random filename for the output
my $output_file = generate_random_filename();

# Write the results to the randomly named .pl file
open(my $out_fh, '>', $output_file) or die "Cannot create output file '$output_file': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# Log Analysis Results\n";
print $out_fh "# Generated from log file: $log_file\n";
print $out_fh "# Error pattern used: $error_pattern\n\n";

print $out_fh "# Total errors found: $error_count\n\n";

print $out_fh "# Error lines:\n";
foreach my $error_line (@error_lines) {
    print $out_fh "# " . $error_line . "\n";
}

print $out_fh "\n# Summary\n";
print $out_fh "my \$total_errors = $error_count;\n";
print $out_fh "my \$source_log = '$log_file';\n";
print $out_fh "my \$error_pattern = '$error_pattern';\n\n";

print $out_fh "# Array of error lines\n";
print $out_fh "my \@error_lines = (\n";
foreach my $error_line (@error_lines) {
    print $out_fh "    \"" . escape_string($error_line) . "\",\n";
}
print $out_fh ");\n\n";

print $out_fh "# Function to escape special characters in strings\n";
print $out_fh "sub escape_string {\n";
print $out_fh "    my \$str = shift;" . "\n";
print $out_fh "    \$str =~ s/\\/\\\\/g;  # Escape backslashes" . "\n";
print $out_fh "    \$str =~ s/\"/\\\"/g;  # Escape quotes" . "\n";
print $out_fh "    return \$str;" . "\n";
print $out_fh "}\n\n";

print $out_fh "\n1; # End of script\n";

close($out_fh);

print "Log analysis complete!\n";
print "Found $error_count errors in '$log_file'\n";
print "Results saved to: $output_file\n";

# Optionally, show the first few errors
if (@error_lines > 0) {
    print "\nFirst few error lines:\n";
    my $show_count = @error_lines > 5 ? 5 : @error_lines;
    for (my $i = 0; $i < $show_count; $i++) {
        print "  $error_lines[$i]\n";
    }
    if (@error_lines > 5) {
        print "  ... and " . (@error_lines - 5) . " more errors\n";
    }
}