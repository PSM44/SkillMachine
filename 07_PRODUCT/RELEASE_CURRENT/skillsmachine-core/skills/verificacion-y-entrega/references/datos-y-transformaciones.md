# Datos publicados y transformaciones

- aprobado: 2026.12.27.03.37
- skill: verificacion-y-entrega
- origen: B-006, B-007
- medicion: SIN MEDIR. Si al medir no ayuda, se retira junto con las lineas que lo citan.

## 1. Transformaciones que deben conservar informacion

No aplica a una transformacion que pierde informacion a proposito. En ese caso se declara antes que
parte se conserva.

1. Definir que significa "equivalente" antes de programar.
2. Separar el original, el resultado esperado y el programa que reconstruye.
3. Reconstruir un artefacto nuevo solo desde lo transformado, sin acceso al original. Copiar el
   original invalida la prueba aunque los hashes coincidan.
4. Transformar otra vez lo reconstruido y comparar.
5. Cambiar un valor, una formula y un metadato, y ver que aparece la diferencia esperada.
6. Comparar dos salidas del mismo motor puede repetir el mismo defecto. Usar un comparador aparte.

## 2. Datos que otros van a consumir

No aplica a un documento plano.

1. Declarar que representa cada fila, sus claves, sus relaciones, que puede faltar y de donde viene.
2. Revisar el producto final, no la etapa intermedia: al copiar tablas se pueden perder claves.
3. No inventar una relacion que el dato no sostiene. Si es externa, declararla y validarla aparte.
4. Pedir a alguien que no conoce el programa que encuentre una relacion y responda una consulta.
