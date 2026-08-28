#include <stdio.h>

int main (void)
{
    int i1, i2, i3;
    int j1, j2, j3;
    int result1, result2, result3;

    i1 = 365;
    i2 = 12258;
    i3 = 996;

    j1 = 7;
    j2 = 23;
    j3 = 4;

    result1 = i1 + j1 - i1 % j1;
    result2 = i2 + j2 - i2 % j2;
    result3 = i3 + j3 - i3 % j3;

    printf ("The result of the first calculation is: %d\n", result1);
    printf ("The result of the second calculation is: %d\n", result2);  
    printf ("The result of the third calculation is: %d\n", result3);

    return 0;

}