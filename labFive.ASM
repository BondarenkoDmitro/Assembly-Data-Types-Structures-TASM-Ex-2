.model small

sseg segment para stack 'stack'
    db 256 dup(?)
sseg ends

dseg segment para public 'data'
    byteVar db ?
    hexVar  db 0Ah
    binVar  db 1010b
    decVar  db 65
    octVar  db 041h
    wordVar dw 1234h
    dwordVar dd 12345678h
    uninitWord dw ?

    charVar db 'A'
    stringVar db 'Hello, World!','$'
    len db $-stringVar

    array1 db 1,2,3,4,5
    array2 dw 10,20,30
    array3 dd 100,200,300

    array2D db 2 dup(3 dup(?))
    array3D db 2 dup(2 dup(2 dup(?)))

    arrayDup1 db 5 dup(0)
    arrayDup2 db 10 dup('0')
    arrayDup3 dw 3 dup(4 dup(?))
dseg ends

cseg segment para public 'code'
    assume cs:cseg,ss:sseg,es:nothing

begin:
    assume ds:dseg
    mov bx,dseg
    mov ds,bx

    mov ah,4Ch
    int 21h

cseg ends

end begin