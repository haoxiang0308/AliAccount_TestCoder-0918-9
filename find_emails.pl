#!/usr/bin/perl
use strict;
use warnings;

# Текст для поиска email-адресов
my $text = "Contact us at admin\@example.com or support\@company.org for assistance. You can also reach john.doe+newsletter\@test-domain.co.uk";

# Регулярное выражение для поиска email-адресов
my $email_regex = qr/[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}/;

# Поиск всех email-адресов
my @emails = $text =~ /$email_regex/g;

# Вывод найденных email-адресов
if (@emails) {
    print "Found emails:\n";
    foreach my $email (@emails) {
        print "$email\n";
    }
} else {
    print "No emails found.\n";
}