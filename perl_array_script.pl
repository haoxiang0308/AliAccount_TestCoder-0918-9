#!/usr/bin/perl
use strict;
use warnings;
use List::Util qw(shuffle);

# Crear un array de ejemplo
my @array = qw/manzana banana cereza datura endibia/;
print "Array original: @array\n";

# Manipular el array: invertirlo
@array = reverse @array;
print "Array invertido: @array\n";

# Manipular el array: barajarlo
@array = shuffle @array;
print "Array barajado: @array\n";

# Agregar un elemento
push @array, 'fresa';
print "Array con nuevo elemento: @array\n";

# Eliminar el primer elemento
shift @array;
print "Array sin el primer elemento: @array\n";