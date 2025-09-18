


org 100h

.code


    mov dx, offset startmsg
    mov ah, 9
    int 21h   

    mov ah, 1
        int 21h
    mov cl, al 

    cmp cl, 'A' 
    
        je Ascending
        
    cmp cl, 'D' 
    
    je Descending

    mov dx, offset wrongmsg
    mov ah, 9
    int 21h
    jmp finish



Descending:
    call bubbleD
    jmp result

result:
    mov dx, offset endmsg
    mov ah, 9
    int 21h
                             
                             
    mov si, offset data
    mov cx, len
vorud:
    mov dl, [si]
    add dl, 30h
    mov ah, 2
    int 21h
    inc si
    loop vorud
    jmp finish

bubbleH:               
    mov si, offset data        
    mov cx, len
loop2h:
    mov di, si
    mov bx, cx
loop3h:
    mov al, [di]
    mov dl, [di + 1]
    cmp al, dl
    jbe noswapH
    mov [di + 1], al
    mov [di], dl
noswapH:
    inc di
    dec bx
    jnz loop3h
    dec cx
    jnz loop2h
    ret
                                  
bubbleD:            
    mov si, offset data
    mov cx, len-1
loop2d:
    mov di, si
    mov bx, cx
loop3d:
    mov al, [di]
    mov dl, [di + 1]
    cmp al, dl
    jge noswapD
    mov [di + 1], al
    mov [di], dl
noswapD:
    inc di
    dec bx
    jnz loop3d
    dec cx
    jnz loop2d
    ret    
    
    
Ascending:
    call bubbleH 
    jmp result




finish:    
    
    mov ah, 4Ch
    int 21h        
    
    

wrongmsg db 10, 13, 'ERROR!!! $' 



.data
data db  0, 4, 1, 5, 3, 2, 7, 6, 8, 9
len equ 10

startmsg db 10, 13, ' A for Ascending OR D for Descending $' 
endmsg db 10, 13, 'Here You Are!!!$'

end  
