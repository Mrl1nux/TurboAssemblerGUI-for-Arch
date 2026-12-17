ideal
model small
stack 100h

dataseg
cadena  db 'SEXO', 0
msg     db 13,10,'Modificadas: $'

codeseg
start:
    mov ax, @data
    mov ds, ax
    mov es, ax          ; stosb escribe en ES:DI

    mov si, offset cadena
    call min            ; convierte la X, regresa CX = cuantas

    call imprimir       ; SI sigue apuntando a la cadena

    mov dx, offset msg
    mov ah, 9
    int 21h
    mov dl, cl          ; CX es de 0 a 9 en este ejemplo
    add dl, '0'
    mov ah, 2
    int 21h

    mov ax, 4C00h
    int 21h

proc min
    push di
    push si
    push ax
    xor cx, cx
    mov di, si
    cld
@@ciclo:
    lodsb               ; AL = [DS:SI], SI++
    cmp al, 0
    je @@fin
    cmp al, 'X'
    jne @@escribir
    add al, 32          ; a minuscula
    inc cx
@@escribir:
    stosb               ; [ES:DI] = AL, DI++
    jmp @@ciclo
@@fin:
    pop ax
    pop si
    pop di
    ret
endp min

proc imprimir
    push ax
    push dx
    push si
    cld
@@ciclo:
    lodsb
    cmp al, 0
    je @@fin
    mov dl, al
    mov ah, 2           ; imprime el caracter en DL
    int 21h
    jmp @@ciclo
@@fin:
    pop si
    pop dx
    pop ax
    ret
endp imprimir

end start
