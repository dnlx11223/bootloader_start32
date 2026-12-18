[ORG 0X7C00]
bits 16
_start:
cli
xor ax, ax
mov ds, ax
mov es, ax
mov ss, ax
mov sp, 0x7c00
mov [boot_drive], dl
sti

disk:
mov bx, 0x8000
mov ah, 0x02
mov al, 1
mov ch, 0
mov dh, 0
mov cl, 2
mov dl, [boot_drive]
int 0x13
jc end
 A20:
cli
in al, 0x92
or al, 0x02
and al, 0xfe
out 0x92, al
gdt_descript:
lgdt [gdtr]
mov eax, cr0
or eax, 0x01
mov cr0, eax
jmp 0x08:0x8000
gdt_start:
gdt:
byte_null dq 0
byte_code db 0xFF, 0xFF, 0x00, 0x00,  0x00, 0x9A, 0xCF, 0x00
byte_date db 0xff, 0xff, 0x00, 0x00, 0x00, 0x92, 0xcf, 0x00
gdt_end:

gdtr:
dw gdt_end - gdt_start - 1
dd gdt_start


end:
jmp $
boot_drive db 0
times 510-($-$$) db 0
dw 0xaa55

