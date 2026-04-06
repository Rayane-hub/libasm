#include "libasm.h"

int main(void)
{
    char *str = "Hello World";
    char dest[50];

    // Test strlen
    printf("Strlen - Real: %zu | Mine: %zu\n\n", strlen(str), ft_strlen(str));

    // Test strcpy
    ft_strcpy(dest, str);
    printf("Strcpy - Real: %s | Mine: %s\n\n", str, dest);

    //  Test strcmp
    printf("Strcmp - Real: %d | Mine: %d\n\n", strcmp("Abb", "Abd"), ft_strcmp("Abb", "Abc"));

    //  Test write
    char *msg = "Hello from ASM !\n";
    int ret;

    printf("--- Test ft_write ---\n\n");
    
    printf("Vrai write : ");
    ret = write(1, msg, ft_strlen(msg));
    printf(" -> retour: %d\n\n", ret);

    printf("Ma ft_write: ");
    ret = ft_write(1, msg, ft_strlen(msg));
    printf(" -> retour: %d\n\n", ret);

    //  Test read
    char buffer[512]; // Une boîte pour stocker ce qu'on lit
    ssize_t res;

    printf("Tape quelque chose : ");
    fflush(stdout); // On force l'affichage du message avant que read bloque le programme

    // 0 = STDIN (Le clavier)
    res = ft_read(0, buffer, 511); 
    
    if (res >= 0)
    {
        buffer[res] = '\0'; // On ferme la chaîne de caractères
        printf("Tu as tape : [%s]\n", buffer);
        printf("Nombre de caractères lus : %zd\n\n", res);
    }
    
    //  Test strdup
    char *src = "Check ma duplication !";
    char *dup;

    dup = ft_strdup(src);
    if (dup) {
        printf("Original : %s\n", src);
        printf("Copie    : %s\n", dup);
        if (ft_strcmp(src, dup) == 0)
            printf("Succès : Les chaînes sont identiques.\n");
        if (src != dup)
            printf("Succès : Les adresses sont différentes (vrai allocation).\n");
        free(dup);
    }
    return (0);
}
