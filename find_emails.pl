#!/usr/bin/perl
use strict;
use warnings;

# Тестовая строка с email-адресами
my $text = 'Please contact us at support@example.com or sales@company.org for more information.';

# Регулярное выражение для поиска email-адресов
my @emails = $text =~ /[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}/g;

# Генерация случайного имени файла
my $random_name = "email_output_" . int(rand(10000)) . "_" . time() . ".txt";

# Открытие файла для записи
open(my $fh, '>', $random_name) or die "Could not open file '$random_name' $!";

# Запись найденных email-адресов в файл
foreach my $email (@emails) {
    print $fh "Found email: $email\n";
}

# Закрытие файла
close($fh);

print "Found emails saved to file: $random_name\n";
foreach my $email (@emails) {
    print " - $email\n";
}