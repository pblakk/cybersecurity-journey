#include <stdio.h>
int main (void)
{
    int F;
    double C;

    F = 27;

    C = (F - 32)  / 1.8;

    printf("Fahrenheit: %d\n", F);
    printf("Celsius: %.2f\n", C);

    return 0;
}