/*=====================================================================
 * Materia:     Lenguajes de Interfaz
 * Unidad:      4
 * Practica 2:  Programacion hibrida entre C y ensamblador
 * Alumno:      Jesus Alfonso Soto Nieto
 * Horario:     10:00 a 11:00 am
 * Docente:     Dr. Jose Luis Medina Jimenez
 * Institucion: Instituto Tecnologico de Culiacan
 *
 * Archivo:     main.c
 * Descripcion: Programa en C que llama al procedimiento Sumar escrito en
 * ensamblador (Sumar.asm) y muestra el resultado en pantalla.
 *=====================================================================*/

/* Estandar io: necesaria para printf */
#include <stdio.h>

/* Prototipo del procedimiento que esta en Sumar.asm.
 * __stdcall debe coincidir con ".model flat, stdcall" del archivo .asm,
 * asi los dos lados usan la misma forma de pasar parametros y limpiar la pila. */
int __stdcall Sumar(int primero, int segundo);

int main(void) {
	int primero = 60;   /* primer numero a sumar */
	int segundo = 40;   /* segundo numero a sumar */

	/* Llamada al procedimiento en ensamblador: C empuja los dos
	 * parametros a la pila y el resultado regresa en el registro EAX */
	int resultado = Sumar(primero, segundo);

	/* Se muestran los datos y el resultado calculado por ensamblador */
	printf("Primer numero: %d\n", primero);
	printf("Segundo numero: %d\n", segundo);
	printf("Resultado (calculado en ensamblador): %d\n", resultado);

	return 0;   /* fin del programa */
}
