# Controles que pueden fallar

- aprobado: 2026.12.27.03.37
- skill: verificacion-y-entrega
- origen: A-002, B-005, B-013, B-015, B-020, C-101, C-203, C-301
- medicion: SIN MEDIR. Si al medir no ayuda, se retira junto con las lineas que lo citan.

Aplica a los controles que deciden una entrega o un cierre. Una revision informativa no lo necesita.

## 1. Probar el control

1. Usar la misma entrada que en la corrida real, sobre una copia.
2. Danar una sola cosa por vez. Si otra suma de control lo notaria antes, recalcularla, para que
   tenga que notarlo el control que se esta probando.
3. El rechazo cuenta solo si es por la razon esperada.
4. Pasar una copia sana antes y despues. Tiene que aceptarla las dos veces.
5. Un control sin esta prueba queda como SIN DEMOSTRAR, y no puede ser la unica base de un aprobado.

Danos minimos: falta la evidencia; la evidencia cambio despues; el artefacto se reemplazo; el
resultado es de otra version; se mezclaron partes de dos conjuntos validos; el resumen dice que
pasa y un paso obligatorio fallo.

## 2. Un resultado es de un solo artefacto

- Anotar hash del artefacto, version del control, fecha y codigo de salida.
- Si una entrega tiene varias partes, comprobar que vienen todas del mismo origen.
- El veredicto final lo calcula un programa a partir de los resultados. Nadie lo escribe a mano.
- Bloqueado, sin correr, vencido o desconocido en un control obligatorio significa que no pasa.
- Comparar contra una lista de lo que deberia estar, hecha aparte. Un comparador que ignora algo da
  cero diferencias. Lo que no corresponde probar se justifica, y no cuenta como probado.

## 3. Quien comprueba

- Declarar quien fue: el mismo autor, otra instancia, otra persona u otra organizacion.
- Dos agentes del mismo modelo, o dos procesos con nombres distintos, no prueban independencia.
- El revisor no puede modificar lo que revisa. Si vio la conclusion del autor, lo dice.
- Si cambia lo auditado, hace falta otra ronda. Fijar antes cuantas rondas y con que presupuesto.
- Conservar los intentos rechazados.

## 4. Niveles de evidencia

Afirmado, probado en laboratorio, probado en uso y probado en produccion. Ninguno sube al siguiente
sin su propia prueba. Una respuesta simulada o un comando de relleno no demuestra una capacidad.

## 5. Validador comun entre proyectos

Los controles repetidos (hashes, rutas, enlaces, codigos, estados) conviene separarlos de las reglas
de cada proyecto, que van en un archivo de datos. El programa comun no existe todavia.
