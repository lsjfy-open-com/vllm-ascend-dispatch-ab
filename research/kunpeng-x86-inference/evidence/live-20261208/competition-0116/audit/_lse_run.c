#include <stdio.h>
int main(void) {
    int x = 0;
    __atomic_add_fetch(&x, 1, __ATOMIC_SEQ_CST);
    printf("%d\n", x);
    return x == 1 ? 0 : 1;
}
