#!/usr/bin/perl
use strict;
use warnings;

# Regular expression for matching email addresses
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Sample text to search for emails (you can replace this with reading from a file)
my $text = 'Contact us at info@example.com or support@mycompany.org for more information. You can also reach john.doe+newsletter@gmail.com';

# Find all email addresses in the text
my @emails = $text =~ /$email_regex/g;

print "Found " . scalar(@emails) . " email addresses:\n";
foreach my $email (@emails) {
    print "$email\n";
}

# Alternative: if you want to read from a file instead of hardcoded text
# open(my $fh, '<', 'input.txt') or die "Could not open file 'input.txt' $!";
# my $content = do { local $/; <$fh> };
# close($fh);
# my @emails = $content =~ /$email_regex/g;