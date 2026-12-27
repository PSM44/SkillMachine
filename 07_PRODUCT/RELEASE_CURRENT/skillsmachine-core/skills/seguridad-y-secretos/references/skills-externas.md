# Revision de una skill o paquete de afuera

- aprobado: 2026.12.27.03.37
- skill: seguridad-y-secretos
- origen: C-104, C-205
- medicion: SIN MEDIR. Si al medir no ayuda, se retira junto con las lineas que lo citan.

La prohibicion de instalar sin revisar vive en `mejora-de-skills`. Aca esta el procedimiento.

1. **Inventario**: origen, quien la mantiene, licencia, version y hash, dependencias, permisos que
   pide y cuando se activa.
2. **Cuarentena**: hasta terminar la revision, sin shell, red, hooks, instalaciones, secretos ni
   carpeta personal real.
3. **Lectura**: buscar comandos destructivos, direcciones externas, lectura de secretos, pedidos
   de privilegios, instrucciones para saltarse controles y choques con las skills vigentes. Un
   escaner ayuda, no reemplaza la lectura.
4. **Prueba aislada**: datos inofensivos, red apagada, escritura solo en una carpeta declarada, y
   al menos un intento de salir de ella que debe fallar.
5. **Decision del humano**: que falta cubre, version fijada, vuelta atras y responsable. El
   resultado es promover, tomar solo la diferencia, marcar como duplicada o rechazar.

La popularidad y un README convincente no son evidencia.
