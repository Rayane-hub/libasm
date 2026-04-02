section .text
    global ft_strlen

ft_strlen:
    mov rax, 0          ; On met le compteur (RAX) à 0

loop:
    cmp byte [rdi + rax], 0 ; On regarde le caractère à l'adresse (RDI + offset) [cite: 42]
    je done                 ; Si c'est le '\0', on saute à la fin
    inc rax                 ; Sinon, on incrémente notre compteur
    jmp loop                ; On recommence la boucle

done:
    ret                     ; On part, la réponse est dans RAX