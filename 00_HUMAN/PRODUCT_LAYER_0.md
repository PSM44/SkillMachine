**BORRADOR, PENDIENTE DE APROBACION DE PABLO**

# Producto, capa 0: que es SkillsMachine

- preparado: 2026.12.27, a partir de lo que el repositorio ya dice
- aprobado: PENDIENTE
- como leerlo: cada afirmacion cita su fuente. Donde no hay fuente, dice **SIN DEFINIR** y le toca a Pablo.

## Que es

SkillsMachine es el mecanismo central para administrar, gobernar, distribuir y mejorar las Skills
y los controles (GRC) que se usan en el trabajo entre personas e IA, en todos los proyectos.
Fuente: `00_HUMAN/HUMAN.OPERATING.MODEL.txt`, bloque `WHAT_IT_IS`.

**Para quien.** Las personas que gobiernan la calidad de esas Skills y controles entre proyectos.
Los asistentes de IA lo usan solo dentro de la autoridad humana.
Fuente: el mismo archivo, bloque `WHO_USES_IT`.

## Que resultado persigue

1. Que una IA que llega en blanco entienda el proyecto y sepa operar sin inventar.
   Fuente: `00_HUMAN/HUMAN.README.txt`, `SALIDA_ESPERADA`.
2. Evitar la dispersion, reducir el autoengano operativo y acelerar salidas reales de producto. No
   producir mas documentacion.
   Fuente: `16_SOURCES/GRC/AA.CONSTITUTION/01.CONSTITUTION.HUMAN.md`, seccion 00.00.
3. Que la mejora circule en los dos sentidos: los proyectos envian oportunidades y SkillsMachine les
   devuelve Skills y controles actualizados.
   Fuente: `00_HUMAN/HUMAN.OPERATING.MODEL.txt`, bloque `PRODUCT_RELATIONSHIP`.

## Primer entregable

El repositorio nombra dos cosas distintas, de dos momentos distintos:

| Entregable | Que es | Estado declarado | Fuente |
| --- | --- | --- | --- |
| `FIRST_DEPLOY_V1` | Un flujo interno minimo, usable y gobernado | Cerrado el 2026-08-29 | BATON, bloque `MB-SM-077C` |
| `skillsmachine-core` 0.1.0 | Las 12 skills y sus guardias, instalables como paquete en cada proyecto | Construido el 2026-12-26. Sus casos de evaluacion no se han corrido | `07_PRODUCT/RELEASE_CURRENT/skillsmachine-core/README.md` y `evals/CASOS.md` |

**Decide Pablo:** si `skillsmachine-core` es el entregable vigente. El borrador lo supone, porque es
lo ultimo que se construyo, pero ninguna decision del repositorio lo dice con esas palabras.

## Limites de inversion

La Constitucion exige definirlos antes de ejecutar (secciones 01.00 y 03.00). Para este producto no
encontre ningun valor escrito, asi que no propongo cifras.

| Limite | Valor |
| --- | --- |
| Horas maximas (`MAX_HOURS`) | **SIN DEFINIR** |
| Sesiones maximas (`MAX_SESSIONS`) | **SIN DEFINIR** |
| Costo maximo (`MAX_COST`) | **SIN DEFINIR** |
| Esfuerzo maximo (`MAX_EFFORT`) | **SIN DEFINIR** |
| Que activa el Plan B (`PLAN_B_TRIGGER`) | **SIN DEFINIR** |
| Que se hace entonces (`PLAN_B_ACTION`) | **SIN DEFINIR** |

Lo que si esta escrito:

- Como maximo un proyecto en despliegue y uno de plataforma a la vez. Lo demas espera.
  Fuente: Constitucion, seccion 02.00.
- Las operaciones centrales no dependen de una IA pagada y deben funcionar sin IA.
  Fuente: `00_HUMAN/HUMAN.OPERATING.MODEL.txt`, bloque `AI_ASSISTANCE`.

## Que no es

Fuente: `00_HUMAN/HUMAN.OPERATING.MODEL.txt`, bloque `WHAT_IT_IS_NOT`, salvo que se indique otra.

- No reemplaza a Wings4.0, que gobierna el portafolio.
- No modifica otros proyectos por su cuenta.
- No es un nucleo que obligue a pagar una IA.
- No es un deposito de prompts (bloque `WHAT_IT_IS`).
- Un laboratorio tecnico no es su proposito central (bloque `ANTIPATRONES`).

## Quien decide

HUMAN manda sobre GRC, GRC sobre Skills, Skills sobre casos de uso, y estos sobre las herramientas.
Una recomendacion de la IA no es una autorizacion.
Fuentes: `00_HUMAN/HUMAN.OPERATING.MODEL.txt`, bloque `JERARQUIA`; `00_HUMAN/ROADMAP.md`, seccion 3.
