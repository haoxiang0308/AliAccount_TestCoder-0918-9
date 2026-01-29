#!/usr/bin/perl
use strict;
use warnings;

# Check if a filename was provided
if (@ARGV != 1) {
    print "Usage: $0 <filename>\n";
    exit 1;
}

my $filename = $ARGV[0];

# Try to open the file
open(my $fh, '<', $filename) or die "Cannot open file '$filename': $!\n";

my %word_freq;

# Read the file line by line
while (my $line = <$fh>) {
    # Remove newline
    chomp $line;
    
    # Convert to lowercase for case-insensitive counting
    $line = lc($line);
    
    # Extract words (alphanumeric sequences)
    while ($line =~ /\b(\w+)\b/g) {
        my $word = $1;
        $word_freq{$word}++;
    }
}

close($fh);

# Print word frequencies in descending order
print "Word Frequency Count:\n";
print "---------------------\n";

# Sort by frequency (descending), then alphabetically for ties
foreach my $word (sort { $word_freq{$b} <=> $word_freq{$a} || $a cmp $b } keys %word_freq) {
    print "$word: $word_freq{$word}\n";
}
