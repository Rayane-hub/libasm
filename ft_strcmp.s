section .text
    global ft_strcmp

ft_strcmp:
    xor rcx, rcx                ; Mettre l'index à 0 (plus rapide que mov rcx, 0)

loop:
    mov al, byte [rdi + rcx]    ; Charger s1[i]
    mov dl, byte [rsi + rcx]    ; Charger s2[i]
    
    cmp al, 0                   ; Fin de s1 ?
    je done
    cmp dl, 0                   ; Fin de s2 ?
    je done
    cmp al, dl                  ; Caractères différents ?
    jne done
    
    inc rcx                     ; Passer au suivant
    jmp loop

done:
    movzx rax, al               ; Convertir s1[i] en 64 bits (remplit de 0)
    movzx rdx, dl               ; Convertir s2[i] en 64 bits (remplit de 0)
    sub rax, rdx                ; Soustraction : RAX = RAX - RDX
    ret