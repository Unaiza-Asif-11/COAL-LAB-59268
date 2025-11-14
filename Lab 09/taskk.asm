.model small 
.stack 100h 
.data 
.code 
main proc 
     mov bx, 0 
     mov ax, 0  
     
label1: add ax, bx 

     inc bx
     
      ;cmp bx, 11
      ;jne label1 
 
; you can also replace above two instructions with following two instructions 

cmp bx, 10 
Jle label1
 
main endp