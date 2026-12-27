# Traspaso, recuperacion y cierre

- aprobado: 2026.12.27.03.37
- skill: continuidad-de-sesion
- origen: B-001, B-003, B-019, C-103, C-301, C-302
- medicion: SIN MEDIR. Si al medir no ayuda, se retira junto con las lineas que lo citan.

## 1. Que lleva el traspaso

- Hora de la evidencia, rama, HEAD, cambios sin confirmar y trabajo local pendiente.
- Siguiente paso seguro y condicion para detenerse.
- De donde sale cada dato. Un HEAD antiguo se marca como historia, no como estado.
- Nunca claves, bases de datos ni ordenes para ejecutar a ciegas.

El punto de entrada es corto y dice donde esta el detalle. Se actualiza cuando cambia algo material,
no en cada microtarea.

## 2. Retomar despues de una interrupcion

1. Mirar el estado real: archivos, git, procesos y registros. Compararlo con lo que dice el traspaso.
2. Separar lo informado, lo observado y lo verificado. Si no coinciden, no cambiar nada hasta
   aclararlo.
3. Un proceso cortado no tiene resultado. No suponer que termino bien.
4. Marcar como vencida la evidencia de una version anterior.
5. Recuperar el trabajo sin confirmar antes de cualquier otra cosa. No restaurar en masa.
6. Seguir con la tarea pendiente, sin reabrir encargos cerrados ni pedir datos que ya estan.

## 3. Cerrar

1. Listar los procesos que inicio la sesion y buscarlos por identificador y hora de inicio, porque los
   identificadores se reutilizan. Los de dueno desconocido se informan y no se detienen.
2. Comparar todos los registros que declaran el final. La misma tarea tiene el mismo estado en todos.
3. Lo que solo puede terminar despues del cierre se nombra como tal y se anota aparte.
4. Buscar en los documentos vigentes la version, el estado y la ruta anteriores. Corregirlos o
   marcarlos como historia.
5. Si sigue otra persona, probar que alguien sin la historia responde, solo con los documentos, cual
   es el siguiente paso, que esta prohibido y que conflictos hay. Cada respuesta equivocada es una
   falla del documento.

## 4. Preguntar no es ordenar

Una consulta de estado se responde sin cambiar el trabajo en curso.
