# ADR-0006 Donde vive el roadmap, y que no es un roadmap

- aprobado: 2026.12.27.01.20
- estado: VIGENTE
- skill: arquitectura-de-proyecto

## Contexto
Pablo reporta que el contenido de ROADMAP se confunde una y otra vez: a veces recibe el plan de
pasos de la tarea puntual, a veces el rumbo del producto, y a veces lo que se esta conversando y
todavia nadie decidio. Las tres cosas tienen nombre de roadmap en la conversacion, pero tienen
ciclos de vida distintos: la tarea muere con la sesion, la idea puede no ocurrir nunca, y el
rumbo es un compromiso. El starter kit no define una carpeta para el roadmap, y el root actual
lo tiene en `SyS`, junto a herramientas, lo que invita a la confusion.

## Decision
El roadmap vive en `00_HUMAN/ROADMAP.md`, porque es un compromiso del humano sobre el rumbo, y
`00_HUMAN` es la autoridad. Lleva solo lo comprometido, con fecha gruesa (mes o trimestre), y
una seccion de lo que se decidio no hacer.

Las otras dos cosas tienen su lugar y no entran ahi:

- El plan de pasos de la tarea en curso va en el BATON, en `03_CONTINUITY`, porque vive y muere
  con la sesion.
- Lo que se esta conversando y aun no se decide va en `02_IDEAS/<tema>/`, hasta que una decision
  lo sube al roadmap o lo descarta por escrito.

## Alternativas descartadas
- Una carpeta `ROADMAP/` propia: multiplica las autoridades sobre el mismo tema y no resuelve
  la confusion, que es de contenido y no de ubicacion.
- Dejarlo en `08_DOCUMENTATION`: el roadmap no es documentacion durable, cambia por decision.
- Dejarlo donde esta hoy en este repositorio, bajo `SyS`: queda entre herramientas y el lector
  no distingue autoridad de maquinaria.

## Consecuencia
La regla queda escrita en una sola frase dentro del catalogo, y el catalogo tiene una tabla que
dice, para cada cosa que uno tiene en la mano, donde va y donde no va. En este repositorio el
roadmap actual sigue en `SyS` hasta que se haga la migracion de estructura, que es trabajo
aparte y necesita plan y vuelta atras.
