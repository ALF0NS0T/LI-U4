;=====================================================================
; Materia:     Lenguajes de Interfaz
; Unidad:      4
; Practica 1:  Posicionamiento del cursor y cambio de colores en consola
; Alumno:      Jesus Alfonso Soto Nieto
; Horario:     10:00 a 11:00 am
; Docente:     Dr. Jose Luis Medina Jimenez
; Institucion: Instituto Tecnologico de Culiacan
;
; Descripcion: El programa cambia los colores de texto y fondo de la
; consola con SetTextColor, limpia la pantalla, coloca el cursor en una
; posicion especifica con Gotoxy y escribe un texto encima de otro con
; un color distinto.
;=====================================================================

INCLUDE Irvine32.inc                

.data
    aviso         BYTE "Presiona una tecla para continuar...",0   ; mensaje inicial
    mensajeInicio BYTE "Texto inicial",0                         ; texto que se escribe en la fila 20
    reemplazo     BYTE "EXTO CAMBIADO",0                         ; texto que se escribe encima, desde la 2da letra

.code
main PROC
    ;COLOR A LA CONSOLA Y TEXTO INICIAL.
    ;El color se arma como: colorTexto + (colorFondo * 16)
    mov eax, yellow + (0001b * 16)  ; texto amarillo, fondo azul (0001b = azul)
    call SetTextColor               ; aplica el color a lo que se escriba despues
    call Clrscr                     ; limpia la pantalla y la pinta con el fondo azul

    mov edx, OFFSET aviso           ; EDX = direccion del mensaje
    call WriteString                ; muestra el mensaje en pantalla
    call ReadChar                   ; espera a que se presione una tecla

    ;POSICIONAR EL CURSOR EN COLUMNA 60, FILA 20.
    mov dl, 60                      ; DL = columna (X)
    mov dh, 20                      ; DH = fila (Y)
    call Gotoxy                     ; mueve el cursor a (60, 20)

    mov edx, OFFSET mensajeInicio   ; EDX = direccion del texto inicial
    call WriteString                ; se escribe a partir de la posicion (60, 20)
    call ReadChar                   ; pausa

    ;REGRESAR EL CURSOR A LA COLUMNA 61 (SEGUNDA LETRA DEL TEXTO).
    mov dl, 61                      ; columna 61
    mov dh, 20                      ; misma fila 20
    call Gotoxy                     ; el cursor queda sobre la letra "e" de "Texto"
    call ReadChar                   ; pausa para ver donde quedo el cursor

    ;CAMBIAR A TEXTO ROJO SOBRE FONDO NEGRO.
    mov eax, red + (black * 16)     ; texto rojo, fondo negro
    call SetTextColor               ; solo afecta lo que se escriba de aqui en adelante
    call ReadChar                   ; pausa

    ;ESCRIBIR ENCIMA DEL TEXTO ANTERIOR.
    mov edx, OFFSET reemplazo       ; EDX = direccion del texto de reemplazo
    call WriteString                ; sobrescribe desde la columna 61: queda "TEXTO CAMBIADO"
    call ReadChar                   ; pausa para ver el resultado

    ;RESTAURAR EL COLOR NORMAL ANTES DE SALIR.
    mov eax, lightGray + (black * 16) ; color normal de la consola (gris sobre negro)
    call SetTextColor
    mov dl, 0                       ; columna 0
    mov dh, 23                      ; fila 23, abajo del texto
    call Gotoxy                     ; para que el mensaje de salida no tape el resultado

    exit                            ; termina el programa (ExitProcess)
main ENDP

END main
