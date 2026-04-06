section .text
    global ft_read

ft_read:
    mov rax, 0          ; 0 est l'ID du syscall 'read' sur Linux 64-bit
    syscall             ; Le programme s'arrête et attend que l'utilisateur tape du texte
    ret