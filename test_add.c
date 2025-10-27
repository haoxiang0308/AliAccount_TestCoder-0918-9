#include <stdio.h>

// Declare the assembly function
extern long add_numbers(long a, long b);

int main() {
    long result = add_numbers(5, 7);
    printf("5 + 7 = %ld\n", result);
    
    result = add_numbers(-3, 8);
    printf("-3 + 8 = %ld\n", result);
    
    result = add_numbers(100, 200);
    printf("100 + 200 = %ld\n", result);
    
    return 0;
}