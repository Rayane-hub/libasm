extern malloc           ; On importe le malloc de la LibC
extern ft_strlen        ; On utilise TES fonctions déjà codées
extern ft_strcpy
extern __errno_location ; Pour la gestion d'erreur propre

section .text
    global ft_strdup

ft_strdup:
    ; RDI contient l'adresse de s1 (la source)
    cmp rdi, 0          ; Sécurité : si s1 est NULL
    je error_null

    ; 1. Calculer la longueur nécessaire
    call ft_strlen      ; RAX = longueur de s1
    inc rax             ; +1 pour le '\0' terminal

    ; 2. Allouer la mémoire
    push rdi            ; Sauvegarde s1 sur la pile (RDI va être écrasé)
    push rax            ; Sauvegarde la longueur (RAX va être écrasé par malloc)
    
    mov rdi, rax        ; Met la taille dans RDI pour malloc(size)
    call malloc wrt ..plt ; Appel de malloc
    
    pop rcx             ; Récupère la longueur dans RCX
    pop rsi             ; Récupère s1 d'origine et le met dans RSI (source pour strcpy)

    ; 3. Vérifier si malloc a réussi
    cmp rax, 0          ; Si malloc renvoie NULL (0)
    je error_malloc

    ; 4. Copier la chaîne
    ; À ce stade : RAX contient l'adresse allouée (destination)
    ;              RSI contient s1 (source)
    mov rdi, rax        ; RDI = destination (pour ft_strcpy)
    call ft_strcpy      ; ft_strcpy(dest, src) renvoie l'adresse de dest dans RAX
    
    ret                 ; On renvoie RAX (la nouvelle chaîne dupliquée)

error_malloc:
    ; Si malloc échoue, errno est déjà mis à jour par malloc lui-même
    mov rax, 0
    ret

error_null:
    mov rax, 0
    ret