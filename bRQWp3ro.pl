#!/usr/bin/perl
use strict;
use warnings;

# Пример текста для поиска email
my $text = q{
    Контактная информация:
    support@example.com
    admin@test.org
    user.name+tag@domain.co.uk
    invalid-email@
    @invalid.com
    valid_email123@sub.domain.com
};

# Регулярное выражение для поиска email
my $email_regex = qr/[a-zA-Z0-9._%+-]+\@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}/;

# Поиск всех совпадений
my @emails = ($text =~ /($email_regex)/g);

print "Найденные email адреса:\n";
foreach my $email (@emails) {
    print "  - $email\n";
}
