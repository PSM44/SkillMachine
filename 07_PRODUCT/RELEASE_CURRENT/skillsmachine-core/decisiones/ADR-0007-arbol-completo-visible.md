# ADR-0007 En este root, el arbol de 25 carpetas se materializa completo

- aprobado: 2026.12.27.02.40
- estado: VIGENTE
- skill: arquitectura-de-proyecto

## Contexto
La regla general prohibe materializar una carpeta sin tres artefactos reales, porque el arbol
crece por simetria y despues nadie encuentra nada. Pablo dijo desde el principio que a el las
carpetas vacias no le complican, y al ver el root migrado reclamo que no estaban las carpetas
que habiamos conversado: la migracion solo habia creado las nueve que tenian contenido.

## Decision
En `C:\01. GitHub\Skills` el arbol se materializa completo: las 25 carpetas de primer nivel y
sus subcarpetas, cada carpeta de primer nivel con un README que dice que va y que NO va, y un
`.gitkeep` en las hojas vacias para que git las conserve.

La regla general no cambia para los demas proyectos. Este root ya tenia una excepcion declarada
en la skill de arquitectura de informacion, y esta decision la extiende y la deja por escrito.

## Alternativas descartadas
- Mantener solo las nueve con contenido: es lo que se hizo, y el dueño del repositorio dijo que
  no es lo que quiere ver.
- Materializar sin README: una carpeta vacia sin explicacion es justo lo que hace que el
  contenido termine en el lugar equivocado.

## Consecuencia
El root muestra el estandar entero, asi que sirve de referencia viva de donde va cada cosa. El
costo es que hay carpetas sin uso, y ese costo lo acepto el dueño del repositorio de forma
explicita.
