.model small
.stack 100h

.data
    msg1 db 'Enter number of subjects: $'
    msg2 db 13,10,'Enter marks: $'
    msg3 db 13,10,'Total Marks = $'
    msg4 db 13,10,'Average Marks = $'
    msg5 db 13,10,'Grade = $'

    gradeA db 'A$'
    gradeB db 'B$'
    gradeC db 'C$'
    gradeD db 'D$'
    gradeF db 'F$'

    subjects db ?
    count db ?
    marks db ?
    total dw 0
    average db ?

.code
main proc
    mov ax, @data
    mov ds, ax

    ; Ask number of subjects
    mov ah, 09h
    lea dx, msg1
    int 21h

    ; Input number of subjects
    mov ah, 01h
    int 21h
    sub al, 30h
    mov subjects, al
    mov count, al

    ; Initialize total = 0
    mov total, 0

input_loop:
    ; Display enter marks message
    mov ah, 09h
    lea dx, msg2
    int 21h

    ; Input marks
    ; This version accepts single digit marks only, like 7, 8, 9
    mov ah, 01h
    int 21h
    sub al, 30h
    mov marks, al

    ; Add marks to total
    mov ah, 0
    mov al, marks
    add total, ax

    ; Decrease count
    dec count
    cmp count, 0
    jne input_loop

    ; Calculate average = total / subjects
    mov ax, total
    mov bl, subjects
    div bl
    mov average, al

    ; Display total
    mov ah, 09h
    lea dx, msg3
    int 21h

    mov ax, total
    call display_number

    ; Display average
    mov ah, 09h
    lea dx, msg4
    int 21h

    mov al, average
    mov ah, 0
    call display_number

    ; Display grade
    mov ah, 09h
    lea dx, msg5
    int 21h

    mov al, average

    cmp al, 8
    jae show_A

    cmp al, 7
    jae show_B

    cmp al, 6
    jae show_C

    cmp al, 5
    jae show_D

    jmp show_F

show_A:
    mov ah, 09h
    lea dx, gradeA
    int 21h
    jmp exit_program

show_B:
    mov ah, 09h
    lea dx, gradeB
    int 21h
    jmp exit_program

show_C:
    mov ah, 09h
    lea dx, gradeC
    int 21h
    jmp exit_program

show_D:
    mov ah, 09h
    lea dx, gradeD
    int 21h
    jmp exit_program

show_F:
    mov ah, 09h
    lea dx, gradeF
    int 21h

exit_program:
    mov ah, 4ch
    int 21h

main endp


; Procedure to display number
display_number proc
    mov bx, 10
    mov cx, 0

divide_loop:
    mov dx, 0
    div bx
    push dx
    inc cx
    cmp ax, 0
    jne divide_loop

print_loop:
    pop dx
    add dl, 30h
    mov ah, 02h
    int 21h
    loop print_loop

    ret
display_number endp

end main