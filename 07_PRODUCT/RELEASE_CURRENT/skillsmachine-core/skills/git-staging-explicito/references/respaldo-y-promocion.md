# Respaldo probado y cambio de muchos archivos

- aprobado: 2026.12.27.03.37
- skill: git-staging-explicito
- origen: B-008, B-014, B-024
- medicion: SIN MEDIR. Si al medir no ayuda, se retira junto con las lineas que lo citan.

Aplica a cambios de varios archivos que deben quedar coherentes, a cambios que no se pueden
deshacer y a mudanzas de carpetas. No aplica a un archivo versionado sin otro trabajo pendiente.

## 1. Respaldo probado, antes del cambio

1. Restaurar el respaldo en una carpeta nueva y vacia, fuera del destino, con un proceso
   distinto del que lo creo.
2. Comparar en ambos sentidos: lista de archivos, tamano, SHA-256 y carpetas vacias. La lista de
   diferencias tiene que quedar vacia.
3. Recordar que un commit guarda solo lo que git sigue. Copiar aparte lo modificado, lo no
   seguido, lo ignorado y las carpetas vacias.
4. Declarar si el respaldo esta en el mismo disco. Protege de un mal cambio, no de perder el disco.

## 2. Cambio de muchos archivos como una sola unidad

1. **Plan**: por cada archivo, la operacion y su hash antes y despues. Si el destino no coincide
   con el plan, detenerse sin cambiar nada.
2. **Diario**: escribir cada paso en disco antes y despues de hacerlo, para que otro proceso
   pueda terminarlo o deshacerlo.
3. **Orden**: publicar al final el archivo que nombra la version vigente.
4. **Falla**: deshacer en orden inverso con el diario. Lo que otro cambio mientras tanto se
   informa, no se pisa.
5. **Ensayo en una copia**: cortar el proceso a la mitad, bloquear un archivo y agregar uno desde
   afuera. Cada caso termina en el estado anterior o en el posterior, nunca en el medio.
6. **Vuelta atras probada**: aplicar, volver y aplicar otra vez, comparando todo cada vez. Si solo
   se probo en la copia, decirlo.

## 3. Restauracion selectiva

- Comparar interfaces, importaciones y puntos de entrada antes de aceptar que un archivo critico
  se redujo mucho. El numero de lineas es una senal, no una prueba.
- Recuperar solo los cambios identificados. Verificar primero que el respaldo no este viejo.
- Un solo responsable integra. Si otro esta escribiendo lo mismo, detener solo lo que choca.

## 4. Registro de respaldos

Hace falta cuando hay mas de un respaldo, o uno que otra persona va a necesitar.

- Una entrada por respaldo: id, nombre, carpeta actual, carpeta original, fecha, SHA-256, bytes,
  contenido, estado y si comparte disco con el original.
- Estados: RESTAURADO (con fecha y evidencia), SOLO_LISTADO, NO_RESTAURABLE. Tener hash no lo
  vuelve restaurado.
- Los documentos citan el id, no la carpeta.
- Despues de una mudanza, comparar por hash, anotar la carpeta nueva y conservar la vieja como
  historia.
