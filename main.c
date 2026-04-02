#include "libasm.h"

int main(void)
{
    char *str = "Hello World";
    char dest[50];

    // Test strlen
    printf("Strlen - Real: %zu | Mine: %zu\n", strlen(str), ft_strlen(str));

    // Test strcpy
    ft_strcpy(dest, str);
    printf("Strcpy - Real: %s | Mine: %s\n", str, dest);

    printf("Strcpy - Real: %d | Mine: %d\n", strcmp("Abb", "Abc"), ft_strcmp("Abb", "Abc"));
    return (0);
}