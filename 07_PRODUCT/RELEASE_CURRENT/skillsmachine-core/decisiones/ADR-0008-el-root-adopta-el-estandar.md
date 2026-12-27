# ADR-0008 El root adopta el estandar de carpetas, y eso cierra el ADR-0002

- aprobado: 2026.12.27.03.10
- estado: VIGENTE
- reemplaza en parte a: ADR-0002

## Contexto
El ADR-0002 decidio que el nucleo se distribuye como paquete y, de paso, que este root conservaba
sus cinco lakes y no adoptaba la forma del starter kit, porque mover mas de 300 referencias
costaba mucho para una ganancia cosmetica. Pablo reviso esa decision el mismo dia: reclamo que el
root seguia desordenado y autorizo la migracion, que ya esta hecha y validada.

## Decision
El root adopta el estandar de carpetas numeradas. Lo que sigue vigente del ADR-0002 es lo
principal: el nucleo se distribuye como paquete versionado y no se copia dentro de cada proyecto.
Lo que queda sin efecto es la parte que decia que este root conservaba las cinco lakes.

Dentro del estandar, las Skills y los GRC son la fuente del producto, en `16_SOURCES`, y el
paquete instalable es la release vigente, en `07_PRODUCT/RELEASE_CURRENT`.

## Consecuencia
La migracion costo lo que decia el ADR-0002 que iba a costar: 2.650 referencias reescritas y cinco
arreglos en validadores y en el build. La ganancia no fue cosmetica para el dueño del repositorio,
que es quien lo usa todos los dias, y esa es la razon por la que se hizo.
