;=====================================================================
; Materia:     Lenguajes de Interfaz
; Unidad:      4
; Practica 2:  Programacion hibrida entre C y ensamblador
; Alumno:      Jesus Alfonso Soto Nieto
; Horario:     10:00 a 11:00 am
; Docente:     Dr. Jose Luis Medina Jimenez
; Institucion: Instituto Tecnologico de Culiacan
;
; Archivo:     Sumar.asm
; Descripcion: Procedimiento en ensamblador que suma dos enteros. Se
; llama desde el programa en C (main.c) y regresa el resultado en EAX.
;=====================================================================

.386                        ; habilita las instrucciones de 32 bits (procesador 80386)
.model flat, stdcall        ; memoria plana de 32 bits y convencion de llamada stdcall,
                            ; la misma que usa __stdcall en el prototipo de C
option casemap:none         ; distingue mayusculas y minusculas, como C (Sumar != sumar)

.code

;---------------------------------------------------------------------
; int __stdcall Sumar(int primero, int segundo)
; Recibe:  primero y segundo por la pila (C los empuja de derecha a izquierda)
; Regresa: EAX = primero + segundo  (C toma el valor de retorno de EAX)
;---------------------------------------------------------------------
Sumar PROC PUBLIC primero:DWORD, segundo:DWORD   ; PUBLIC: visible para el enlazador y main.c

	mov eax, primero        ; EAX = primer parametro (60)
	add eax, segundo        ; EAX = EAX + segundo parametro (60 + 40 = 100)

	ret                     ; regresa a C; con stdcall el procedimiento limpia la pila (ret 8)

Sumar ENDP

END                         ; sin "END main": el punto de entrada es main() de C
