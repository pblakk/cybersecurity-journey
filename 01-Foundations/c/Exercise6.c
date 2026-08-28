#include <stdio.h>
int main (void)
{
    double x;
    double result;
    x = 2.55;

    result = 3 * x * x * x - 5 * x * x + 6;
    printf ("result = %.2f\n", result);
    return 0;
}