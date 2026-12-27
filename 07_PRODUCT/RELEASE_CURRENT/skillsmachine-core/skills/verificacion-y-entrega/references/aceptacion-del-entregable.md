# Aceptacion del archivo entregado

- aprobado: 2026.12.27.03.37
- skill: verificacion-y-entrega
- origen: A-006, B-011, B-021, C-302
- medicion: SIN MEDIR. Si al medir no ayuda, se retira junto con las lineas que lo citan.

Aplica cuando un archivo terminado va a otra persona. No aplica a un prototipo para su autor ni a un
script interno.

1. **Una identidad**: fijar el hash de la fuente, del resultado construido y del archivo entregado.
   Si cambia un byte, las pruebas empiezan de nuevo.
2. **Construccion repetible**: construir dos veces en carpetas distintas y comparar. Si difieren,
   buscar la causa. Decir si fue en el mismo equipo.
3. **Ambiente limpio**: un sistema sin herramientas de desarrollo ni la fuente. Comprobar primero que
   esta limpio. Reservarlo para el candidato final, porque es caro.
4. **Usuario comun**: cuenta normal, primer arranque real, siguiendo la guia desde la primera linea.
   La tarea principal completa, una entrada danada, una cancelacion y una carpeta sin permiso.
5. **Fallas provocadas**: cerrar a la mitad, dejar vencer el tiempo y dar una carpeta que apunta
   afuera. Al final no quedan procesos ni archivos sueltos.
6. **Despues de publicar**: volver a probar lo publicado y tener ensayada la vuelta atras.

No reemplazan una a otra: prueba de la fuente, prueba del archivo final en el equipo del autor,
ambiente limpio, uso por una persona y auditoria externa. La aceptacion humana es aparte.

Un paquete entregado en otra carpeta no es un cambio aplicado en el proyecto. Decir cual de los dos es.

**Salida**: una tabla con cada afirmacion, su evidencia, su hash y PASA, FALLA o NO PROBADO.

## Cuando se puede llamar beta

Resumen de `16_SOURCES/GRC/01.CONTROLS/CONTROL.BETA_FUNCTIONALITY_GATE.txt` (solo en SkillsMachine),
tomado el 2026-12-27.

Es beta si otra persona sabe donde empezar, ejecuta un flujo real y obtiene un resultado que le sirve,
lo puede repetir, y se muestra en cinco minutos. Todo eso sin leer el repositorio ni pedir
explicaciones. Informes, planes y documentos internos no son beta: son trabajo interno.
