#include <stdio.h>
#include "rust_libs.h"

int main(void)
{
    int a = rust_static_add(10, 20);
    int b = rust_shared_add(30, 40);

    printf("rust_static_add: %d\n", a);
    printf("rust_shared_add: %d\n", b);

    return 0;
}