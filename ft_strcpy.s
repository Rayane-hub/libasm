section .text
    global ft_strcpy

ft_strcpy:
    mov rcx, 0          ; On commence à l'index 0
    ; Pas besoin de mettre RDI dans RAX tout de suite, 
    ; on le fera à la fin pour respecter la valeur de retour.

loop:
    mov al, byte [rsi + rcx]   ; 1. On prend une lettre de la SOURCE (RSI)
    mov byte [rdi + rcx], al   ; 2. On la pose dans la DESTINATION (RDI)
    
    cmp al, 0                  ; 3. Est-ce que la lettre qu'on vient de manipuler était le \0 ?
    je done                    ; 4. Si OUI, on a fini !
    
    inc rcx                    ; 5. Sinon, on passe à l'index suivant
    jmp loop                   ; 6. Et on recommence

done:
    mov rax, rdi               ; 7. IMPORTANT : strcpy renvoie le pointeur destination (RDI)
    ret