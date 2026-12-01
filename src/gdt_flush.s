bits 32
section .text
global gdt_flush

; charge la nouvelle GDT dans le processeur et actualise les segments

gdt_flush:
    ; recupere l'arg passe en C `(uint32_t)&gp` et la copie dans eax
    mov eax, [esp + 4]
    ; indique au processeur ou se trouve la GDT et la taille qu'elle occupe
    lgdt [eax]

    mov ax, 0x10    ; 2e entree: Kernel Data
    mov ds, ax
    mov es, ax
    mov fs, ax
    mov gs, ax

    mov ax, 0x18    ; 3e entree: Kernel Stack
    mov ss, ax

    jmp 0x08:.flush ; 1e entree: Kernel Code

.flush:
    ret
