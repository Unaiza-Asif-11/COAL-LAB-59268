.model small 
.stack 100h 
.data 
.code 
main proc 
 
mov cx, 26   ; loop will be executed 26 times 
mov dx, 97   ; ASCII of a 
 
CapLet: ; name of loop 
 
Mov ah, 2 
Int 21h 
 
Inc dx ;increment of value in dx register alternate add dx,1 
 
Loop CapLet ; calling loop,  
 
mov ah,4ch 
int 21h 
main endp 
end main 