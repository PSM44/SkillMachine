**BORRADOR, PENDIENTE DE APROBACION DE PABLO**

# Propuesta de poda del BATON

- preparado: 2026.12.27
- alcance: solo propone. `00.0_BATON_SKILLMACHINE.txt` no se toco.

## El problema

El BATON pesa 145.782 bytes en 3.172 lineas. Debe servir para arrancar en frio, pero casi todo es
historia de cierres de mayo a agosto. Ademas, su bloque vigente describe la rama `main` en agosto y
no menciona la estructura nueva ni el paquete.

## Que se queda y que sale

| Lineas | Que es | Bytes | Propuesta |
| --- | --- | --- | --- |
| 1 a 173 | Cinco bloques del 29 de agosto al 1 de septiembre | 9.990 | Se resume en un estado nuevo |
| 174 a 630 | Continuidad y cierres de mayo y junio, el primero marcado como superado | 21.595 | Sale |
| 631 a 1134 | BATON completo del 3 de mayo | 15.381 | Sale |
| 1135 a 3172 | Cierres del 12 de mayo al 12 de agosto | 98.816 | Sale |

**Cuanto quedaria.** Un BATON de unos 4 KB, estimado: rama y HEAD, tarea activa, bloqueos, siguiente
paso, limites de lo que la IA puede tocar y punteros. Saldrian 135.792 bytes, el 93 por ciento.

## A donde va lo que sale

1. **La historia**, lineas 174 a 3172, literal y sin corregir, a
   `90_ARCHIVE/BATON/BATON.HISTORIA.20260503-20260901.txt`. Las lineas 1 a 173 se copian al mismo
   archivo antes de resumirlas.
2. **Las decisiones vigentes** `D-H-001` a `D-H-008` y `Q-PROD-001` a `Q-PROD-005`, lineas 126 a 173,
   a `00_HUMAN/DECISIONS/`. Son decisiones, no estado, y no deben perderse con la poda.
3. **Las reglas sueltas** que haya en los bloques antiguos: se compara cada una con las Skills y los
   controles. Si ya existe, no se hace nada. Si no existe, va a `02_IDEAS/SKILLS_PROPOSED` como candidata.

El punto 3 no esta hecho. Una busqueda por palabras encontro reglas en esos bloques, por ejemplo en
las lineas 846, 1648 y 2499, pero no las compare una por una. Conviene hacerlo antes de podar.

## Como se comprueba

- El archivo de historia, unido, da el mismo SHA256 que el BATON de antes de la poda.
- `Validate-System.ps1` pasa.
- Una IA en blanco responde, leyendo solo el BATON nuevo, que proyecto es, en que rama esta, que se
  esta haciendo y que no puede tocar. Asi se cumple `D-H-004`.

**Vuelta atras.** Todo es un solo commit: se revierte y el BATON vuelve completo.

## Que no cambia

La ruta y el nombre del BATON. Los usan `Test-SessionCloseReadiness.ps1`, `Start-SkillsMachine.ps1` y
`New-SessionContinuePackage.ps1`. El primero compara la fecha de su ultimo commit, no su contenido.

## Lo que decide Pablo

Si se hace la poda, y si la historia va a `90_ARCHIVE/BATON` como se propone.
