extern __errno_location ; Fonction externe qui donne l'adresse de errno

section .text
    global ft_write

ft_write:
    mov rax, 1              ; syscall write
    syscall                 ; appel au noyau
    
    cmp rax, 0              ; si le retour est >= 0, tout va bien
    jge done
    
    ; --- GESTION D'ERREUR ---
    neg rax                 ; on transforme le code d'erreur (ex: -9) en positif (9)
    push rax                ; on sauvegarde cette valeur sur la pile
    call __errno_location wrt ..plt ; on demande l'adresse de errno
    pop qword [rax]         ; on met la valeur d'erreur à l'adresse reçue
    mov rax, -1             ; on renvoie -1 comme prévu par la doc
    
done:
    ret