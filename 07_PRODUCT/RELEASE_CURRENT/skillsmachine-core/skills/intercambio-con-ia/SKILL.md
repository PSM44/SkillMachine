---
name: intercambio-con-ia
description: "Prepara y entrega contexto y evidencia a una IA sin inundarla ni perder archivos. Usala cuando haya que subir contexto o resultados a un chat, cuando una entrega se deba partir en tandas, y cuando se use una carpeta temporal de intercambio. No la uses para decidir el contenido ni para publicar en el repositorio."
license: Proprietary
metadata:
  aprobado: "2026.12.27.03.37"
  estado: VIGENTE
  dueno: Pablo San Martin
  fuentes: "16_SOURCES/SKILLS/01.SKILLS/SKILL.COMPACT_UPLOAD_PACK_EXECUTION.txt; 16_SOURCES/SKILLS/01.SKILLS/12.SKILL.DRAG_AND_DROP.txt; 16_SOURCES/SKILLS/01.SKILLS/SKILL.REPO.TEMP_ARTIFACT_MANAGEMENT.txt"
  controles: "16_SOURCES/GRC/01.CONTROLS/GRC.COMPACT_UPLOAD_PACK_ONLY.txt; 16_SOURCES/GRC/01.CONTROLS/GRC.USECASE_TEMP_UPLOAD_STAGING.txt"
  ultima_evaluacion: "PENDIENTE"
---
# Intercambio con una IA

## Contrato

**Cuando aplica.** Hay que subir contexto o evidencia a un chat. Una entrega no cabe de una vez. Se usa la carpeta de intercambio.

**Cuando no aplica.** Decidir que contenido va. Publicar en el repositorio.

**Como.**
1. Vaciar la carpeta de intercambio antes de escribir, solo si tiene un unico dueno declarado y no guarda evidencia que todavia haga falta. Si no, borrar solo lo que creo la propia corrida. Queda plana, sin subcarpetas. [sin medir: B-018]
2. Consolidar la evidencia en el menor numero de archivos, con un maximo de diez. Diez es el techo, no la meta.
3. Dejar un inventario de lo que hay que subir, y no pedir nada fuera de ese inventario.
4. Para una entrega en tandas, numerarlas y declarar cuantas son. Quien recibe confirma exactamente que recibio.
5. Al terminar, en la carpeta solo quedan los archivos del inventario.
6. Al recibir instrucciones largas, comprobar que llegaron completas antes de actuar: hash, secciones y marca de fin. Ver `references/recepcion-y-temporales.md`. [sin medir: B-016]

**Cuando termina.** Cuando el inventario y los archivos coinciden, y quien recibe confirmo la lista.

**Permitido.** Escribir en la carpeta de intercambio. Consolidar. Declarar una excepcion justificada.

**Prohibido.**
- Pedir que se suban logs crudos o el repositorio completo. En su lugar, consolidar.
- Dejar archivos vacios o sobras de una corrida anterior.
- Tratar la carpeta temporal como respaldo o como fuente. Es desechable.
- Subcarpetas dentro de la carpeta de intercambio.
- Inventar la parte que falta de una instruccion cortada. En su lugar, pedirla, y mientras tanto hacer solo lo reversible que el texto recibido define por completo. [sin medir: B-016]
- Dar por propio un temporal por su nombre, fecha, hash o carpeta. En su lugar, informarlo y no tocarlo. [sin medir: B-018]

**Por que.** Subir de mas cuesta contexto y hace perder lo que importa entre el ruido, y una carpeta temporal tratada como respaldo termina siendo la unica copia de algo que importaba.

## Detalle

El metodo y los modos de salida estan en `16_SOURCES/SKILLS/01.SKILLS/SKILL.COMPACT_UPLOAD_PACK_EXECUTION.txt`, con su control en `16_SOURCES/GRC/01.CONTROLS/GRC.COMPACT_UPLOAD_PACK_ONLY.txt`.
El protocolo de tandas, en `16_SOURCES/SKILLS/01.SKILLS/12.SKILL.DRAG_AND_DROP.txt`.
Las clases de carpeta temporal y su autoridad, en `16_SOURCES/SKILLS/01.SKILLS/SKILL.REPO.TEMP_ARTIFACT_MANAGEMENT.txt`.

## Nota para Pablo

Con el paquete instalado como plugin, buena parte de este intercambio manual deja de hacer falta, porque la IA lee las skills desde el proyecto. Queda para evidencia y para chats sin acceso al repositorio.
