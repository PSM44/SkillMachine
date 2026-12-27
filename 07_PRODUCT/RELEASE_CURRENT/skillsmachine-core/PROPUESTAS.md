# Mapa de las 45 propuestas

## Resumen

1. Entraron 44 propuestas y se descarto 1. Tambien quedaron fuera dos puntos de propuestas agrupadas.
2. Los contratos crecieron cerca de 23 por ciento, de 36.620 a 45.226 bytes, contando la skill nueva.
3. Se agregaron una skill candidata, 13 anexos y tres reglas mecanicas.
4. Nada esta medido todavia: no se sabe si las skills ayudan mas que antes.
5. El siguiente paso es medir, y esa decision es de Pablo.

## Datos del mapa

- aprobado: 2026.12.27.03.37
- decision: Pablo eligio incorporar las 45 propuestas el 2026-12-27
- medicion: NINGUNA esta medida. Incorporada no significa probada

Cada linea agregada a una skill termina en `[sin medir: ID]`, y cada anexo lo dice en su encabezado.
Para retirar una propuesta, buscar su ID en el paquete, sacar esas lineas y anotarlo aca.

El repositorio es publico, asi que los proyectos de origen figuran como A, B y C.
El conteo es 6 de A, 26 de B y 13 de C. En C, dos archivos agrupan varias propuestas y cuentan como una cada uno.

Avance: 44 incorporadas, 1 descartada, 0 pendientes.

## Propuestas

| Id | Origen | Proyecto | Que dice | Destino | Donde quedo, o por que no | Estado |
| --- | --- | --- | --- | --- | --- | --- |
| A-001 | SP-20261226-001 | A | Una sola version activa por tema, y cual reemplaza a cual | Contrato | mejora-de-skills | Incorporada, sin medir |
| A-002 | SP-20261226-002 | A | Un validador comun con las reglas de cada proyecto en un archivo de datos | Anexo | verificacion-y-entrega/references/controles-que-fallan.md. Entra el metodo. El programa no se construyo: es una herramienta, no una regla | Incorporada, sin medir |
| A-003 | SP-20261226-003 | A | Cada familia de codigos tiene un archivo dueno, y los demas solo la citan | Contrato | arquitectura-de-proyecto | Incorporada, sin medir |
| A-004 | SP-20261226-004 | A | Resolver la contradiccion de las lineas en blanco y la de carpetas vacias | Contrato | ejecucion-de-scripts. Ver conflicto 1. Lo de carpetas ya lo resolvio el ADR-0007 | Incorporada, sin medir |
| A-005 | SP-20261226-005 | A | Registro de lectura con version y hash de cada skill antes de modificar | Descartada | Cuesta un documento por tarea y el propio autor admite que el hash no prueba comprension. Es mas barato registrar de forma automatica que skill se cargo | Descartada |
| A-006 | SP-20261226-006 | A | Probar el paquete portable exacto, en copia limpia y con fallos provocados | Anexo | verificacion-y-entrega/references/aceptacion-del-entregable.md | Incorporada, sin medir |
| B-001 | SP-20261215-001 | B | Quien ejecuta no edita los documentos de autoridad ni aprueba su propia propuesta | Contrato | continuidad-de-sesion | Incorporada, sin medir |
| B-002 | SP-20261215-002 | B | Resolver la ruta real, con enlaces, antes de escribir; no borrar lo desconocido | Contrato | seguridad-y-secretos, con detalle en references/rutas-e-inspeccion.md | Incorporada, sin medir |
| B-003 | SP-20261215-003 | B | Punto de control compacto y recuperacion contrastada con el estado real | Contrato | continuidad-de-sesion, con detalle en references/traspaso-y-cierre.md | Incorporada, sin medir |
| B-004 | SP-20261215-004 | B | Un informe o un script no es avance si el producto no cambio | Contrato | inicio-de-proyecto | Incorporada, sin medir |
| B-005 | SP-20261215-005 | B | Evidencia ligada al artefacto, y lo no probado no cuenta como aprobado | Contrato | verificacion-y-entrega. Su autor la reemplazo por B-015 | Incorporada, sin medir |
| B-006 | SP-20261215-006 | B | Probar una transformacion reconstruyendo desde lo transformado, sin copiar el original | Anexo | verificacion-y-entrega/references/datos-y-transformaciones.md | Incorporada, sin medir |
| B-007 | SP-20261215-007 | B | Datos publicados con claves, relaciones y significado que otro pueda descubrir | Anexo | verificacion-y-entrega/references/datos-y-transformaciones.md | Incorporada, sin medir |
| B-008 | SP-20261215-008 | B | Restaurar de forma selectiva, sin perder trabajo valido | Contrato | git-staging-explicito, con detalle en references/respaldo-y-promocion.md | Incorporada, sin medir |
| B-009 | SP-20261215-009 | B | Dos intentos equivalentes sin avance obligan a cambiar de estrategia | Contrato | problemas-e-incidentes. Ver conflicto 4 | Incorporada, sin medir |
| B-010 | SP-20261215-010 | B | Entregar a la persona solo tareas mecanicas completas, contando su tiempo | Contrato | seleccion-de-modelo, con detalle en references/costo-y-adopcion.md | Incorporada, sin medir |
| B-011 | SP-20261215-011 | B | Separar fuente probada, publicada y aceptada por una persona | Contrato | verificacion-y-entrega. Su autor la reemplazo por B-021 | Incorporada, sin medir |
| B-012 | SP-20261215-012 | B | Toda mejora pasa de idea a propuesta y a prueba, con casos reservados | Contrato | mejora-de-skills, con detalle en references/ciclo-de-propuesta.md | Incorporada, sin medir |
| B-013 | SP-20261221-013 | B | Auditor que no participo, y nueva ronda si cambia lo auditado | Contrato | verificacion-y-entrega. Su autor la reemplazo por B-015 | Incorporada, sin medir |
| B-014 | SP-20261225-014 | B | Un respaldo vale despues de restaurarlo; muchos archivos cambian como una unidad | Contrato | git-staging-explicito, con detalle en references/respaldo-y-promocion.md | Incorporada, sin medir |
| B-015 | SP-20261225-015 | B | Un control tiene que demostrar que puede fallar, y su resultado es de un solo artefacto | Contrato | verificacion-y-entrega, con detalle en references/controles-que-fallan.md | Incorporada, sin medir |
| B-016 | SP-20261225-016 | B | Comprobar que una instruccion larga llego completa antes de actuar | Contrato | intercambio-con-ia, con detalle en references/recepcion-y-temporales.md | Incorporada, sin medir |
| B-017 | SP-20261225-017 | B | Inspeccionar sin dejar rastro, tampoco en el indice de git | Contrato | seguridad-y-secretos, con detalle en references/rutas-e-inspeccion.md | Incorporada, sin medir |
| B-018 | SP-20261225-018 | B | Borrar solo lo que creo la propia corrida | Contrato + Regla mecanica | intercambio-con-ia y git-staging-explicito. Regla GIT-CLEAN-FORZADO. Ver conflicto 5 | Incorporada, sin medir |
| B-019 | SP-20261225-019 | B | Cerrar con los procesos reales terminados y los registros de acuerdo | Contrato | continuidad-de-sesion, con detalle en references/traspaso-y-cierre.md | Incorporada, sin medir |
| B-020 | SP-20261225-020 | B | El contenido es dato, no orden | Contrato | seguridad-y-secretos. El revisor sin las conclusiones del autor va en verificacion-y-entrega | Incorporada, sin medir |
| B-021 | SP-20261225-021 | B | Aceptar el archivo entregado como lo recibe su usuario | Skill nueva | verificacion-y-entrega, con detalle en references/aceptacion-del-entregable.md | Incorporada, sin medir |
| B-022 | SP-20261225-022 | B | Un valor repetido tiene un solo dueno; tres contradicciones entre textos vigentes | Contrato | mejora-de-skills. Ver conflicto 1. Las correcciones en 16_SOURCES y 18_TOOLS quedan sin hacer: tocan canon fuera del paquete | Incorporada, sin medir |
| B-023 | SP-20261225-023 | B | Cada requisito de un documento apunta a la clausula que lo exige | Anexo | verificacion-y-entrega/references/contratos-de-documentos.md | Incorporada, sin medir |
| B-024 | SP-20261225-024 | B | Registro de respaldos: donde estan y que se probo de cada uno | Anexo | git-staging-explicito/references/respaldo-y-promocion.md. El programa que compara no se construyo | Incorporada, sin medir |
| B-025 | SP-20261225-025 | B | En el roadmap, los modulos del producto van separados del trabajo | Contrato | arquitectura-de-proyecto, con detalle en references/producto-y-roadmap.md. Ver conflictos 2 y 3 | Incorporada, sin medir |
| B-026 | SP-20261225-026 | B | Lista de modulos como dato, comparada con el codigo, y documentos leidos por otro | Anexo | arquitectura-de-proyecto/references/producto-y-roadmap.md. El programa que compara no se construyo | Incorporada, sin medir |
| C-101 | SP-101 | C | Cada aprobado declara evidencia, ambiente y quien comprobo | Contrato | verificacion-y-entrega. C-203 es su version posterior | Incorporada, sin medir |
| C-102 | SP-102 | C | Costo auditable por resultado, y cambio de proveedor con permiso | Contrato | seleccion-de-modelo, con detalle en references/costo-y-adopcion.md. C-204 es su version posterior | Incorporada, sin medir |
| C-103 | SP-103 | C | El traspaso lleva la hora de la evidencia, y una sesion en blanco lo entiende | Contrato | continuidad-de-sesion, con detalle en references/traspaso-y-cierre.md | Incorporada, sin medir |
| C-104 | SP-104 | C | Revisar en cuarentena una skill de afuera | Regla mecanica + Anexo | Reglas DESCARGA-EJECUTADA y SKILL-EXTERNA-DIRECTA; seguridad-y-secretos/references/skills-externas.md | Incorporada, sin medir |
| C-105 | SP-105 | C | Leer una vez, agrupar comprobaciones y guardar estado despues de cada hito | Anexo | problemas-e-incidentes/references/ejecucion-eficaz.md. Ver conflicto 7 | Incorporada, sin medir |
| C-201 | SP-201 | C | Ficha y prueba real antes de ofrecer una capacidad nueva | Anexo | seleccion-de-modelo/references/costo-y-adopcion.md | Incorporada, sin medir |
| C-202 | SP-202 | C | Adopcion en otro proyecto con responsable, contrato y vuelta atras | Anexo | seleccion-de-modelo/references/costo-y-adopcion.md | Incorporada, sin medir |
| C-203 | SP-203 | C | Quien hace, quien comprueba y quien acepta son distintos | Contrato | verificacion-y-entrega | Incorporada, sin medir |
| C-204 | SP-204 | C | Costo desconocido no es costo cero | Contrato | seleccion-de-modelo | Incorporada, sin medir |
| C-205 | SP-205 | C | Flujo de promocion de una skill externa | Regla mecanica + Anexo | Las mismas dos reglas de C-104; seguridad-y-secretos/references/skills-externas.md | Incorporada, sin medir |
| C-301 | SP-011 a 018 (un archivo) | C | Ocho propuestas de evidencia, traspaso, vocabulario y custodia | Contrato | continuidad-de-sesion e inicio-de-proyecto. Desglose abajo | Incorporada, sin medir |
| C-302 | SP-001 a 010 (un archivo) | C | Diez mejoras a skills transversales, entre ellas el roadmap de 18 secciones | Contrato | mejora-de-skills y continuidad-de-sesion. Desglose abajo: la 004 se descarto | Incorporada, sin medir |
| C-303 | PROP-SKILL-EFFECTIVE-EXECUTION-001 | C | Ejecucion eficaz: resultado primero, recuperacion de fallas y esfuerzo adaptado | Contrato | problemas-e-incidentes, con detalle en references/ejecucion-eficaz.md. Ver conflictos 4 y 6 | Incorporada, sin medir |

## Desglose de C-301

| Punto | Que dice | Donde quedo, o por que no |
| --- | --- | --- |
| 011 | No aceptar una prueba simulada como evidencia de capacidad | verificacion-y-entrega, anexo de controles |
| 012 | La sesion nueva encuentra sola el siguiente paso | continuidad-de-sesion, anexo de traspaso |
| 013 | Contrato para medios de instalacion sin conexion | Descartada: es de la infraestructura de ese proyecto, no es transversal |
| 014 | Informado no es lo mismo que verificado | verificacion-y-entrega, contrato |
| 015 | Cambiar el roadmap sin perder lo anterior | arquitectura-de-proyecto, anexo de producto y roadmap |
| 016 | Revisar permisos y requisitos antes de instalar un entorno | seleccion-de-modelo, anexo de costo y adopcion |
| 017 | No encadenar informes sin avance funcional | inicio-de-proyecto, contrato (junto con B-004) |
| 018 | Dos agentes del mismo modelo no prueban independencia | verificacion-y-entrega, anexo de controles |

## Desglose de C-302

| Punto | Que dice | Donde quedo, o por que no |
| --- | --- | --- |
| 001 | Aprobada no significa instalada | mejora-de-skills, anexo del ciclo |
| 002 | Meta de dos iteraciones, limite de tres | problemas-e-incidentes (junto con B-009) |
| 003 | Contrato de aceptacion para documentos | verificacion-y-entrega, anexo de contratos de documentos |
| 004 | Roadmap obligatorio de 18 secciones y 4 diagramas | Descartada: ver conflicto 3 |
| 005 | Un paquete entregado afuera no es un cambio aplicado | verificacion-y-entrega, anexo de aceptacion |
| 006 | Punto de entrada compacto, y no regenerar el BATON por cada microtarea | continuidad-de-sesion, anexo de traspaso |
| 007 | Informado, verificado y aceptado son tres estados | verificacion-y-entrega, contrato |
| 008 | Glosario con alias y terminos que no son equivalentes | mejora-de-skills, anexo del ciclo |
| 009 | Preguntar por el estado no cambia la ejecucion | continuidad-de-sesion, anexo de traspaso |
| 010 | Seguir a que documentos afecta una decision | mejora-de-skills, anexo del ciclo |

## Conflictos

Se incorporo la version coherente con el canon vigente. La otra queda anotada aca.

1. **Lineas en blanco del bloque final (A-004, B-022).** Las propuestas no piden seis: piden elegir un numero y retirar el otro, y dejan la eleccion al humano. Hace falta elegir porque el repositorio se contradice consigo mismo:
   - `16_SOURCES/GRC/01.CONTROLS/CONTROL.SCRIPT_OUTPUT_AI_TAIL.txt` pide seis en las lineas 26 y 55, y cinco en la 170.
   - `16_SOURCES/SKILLS/01.SKILLS/SKILL.SCRIPT_OUTPUT_AI_TAIL_CONTRACT.txt` pide seis en las lineas 24, 84 y 96, y cinco en la 170.
   - `SKILL.POWERSHELL.INTERACTIVE_SAFETY.txt` pide cinco, sin contradecirse.
   - La funcion `New-AiTail` imprime cinco y su prueba J2 exige exactamente cinco.
   Estado: CERRADO para el paquete, ABIERTO para el repositorio. El paquete dice cinco, que es lo unico que hoy pasa la prueba J2, y sus tres scripts se corrigieron para imprimir cinco. Siguen diciendo seis las cinco lineas de canon citadas arriba. Pasar todo a seis exige cambiar esas cinco lineas, la funcion, la prueba J2 y el BUILD que recompila el prompt de Session Continue; pasar todo a cinco exige solo cambiar esas cinco lineas. Lo autoriza Pablo.
2. **Estado "deseado" dentro del roadmap (B-025).** Choca con el ADR-0006: lo no comprometido vive en `02_IDEAS`. Entra la separacion entre producto y trabajo, sin ese estado.
3. **Roadmap de 18 secciones y 4 diagramas (C-302, punto 004) contra B-025.** Un roadmap puede cumplir las 18 secciones y no decir que hace el producto, que es la confusion que el ADR-0006 quiere evitar. Entra B-025 y se descarta la otra.
4. **Dos intentos o tres (B-009, C-302, C-303).** Conviven: a la segunda falla equivalente se cambia de estrategia, y a la tercera se escala, como ya decia `problemas-e-incidentes`.
5. **Vaciar la carpeta o borrar solo lo propio (B-018).** Vaciar sigue valiendo si la carpeta tiene un unico dueno y no guarda evidencia necesaria. En cualquier otra, se borra solo lo propio.
6. **No detenerse por costo (C-303) contra el corte por presupuesto.** Manda el corte de `seleccion-de-modelo`. Entra solo la idea de ajustar la profundidad al riesgo.
7. **Agrupar commit y publicacion en un solo paso (C-105).** Choca con la autorizacion explicita. Se agrupan solo las comprobaciones previas.

## Contradicciones con las tres skills candidatas

Aparecieron el 2026-12-27 al escribir `ejecucion-multifrente`, `forma-de-trabajo` y
`exploracion-de-skills`. No son parte de las 45 propuestas. Ninguna skill anterior cambio: mientras no
haya una decision de Pablo, rige la skill que ya estaba.

| N | Que dice el documento de origen | Que dice el paquete | Como quedo | Estado |
| --- | --- | --- | --- | --- |
| 1 | NTV: mantener activos varios frentes | `inicio-de-proyecto`: no abrir un segundo frente sin cerrar, pausar o bajar el anterior | Conviven: en `ejecucion-multifrente` un frente es una parte del mismo resultado, y un objetivo nuevo sigue a `inicio-de-proyecto` | INTERPRETACION, pendiente de confirmar por Pablo |
| 2 | NTV: no leer fuera del root sin permiso formal | `seguridad-y-secretos`: se puede leer fuera para consultar | A favor de `seguridad-y-secretos`. La regla de NTV no se copio | Provisional |
| 3 | NTV: ni los temporales van fuera del root | `intercambio-con-ia` usa una carpeta de intercambio externa, y `Exportar-Skills.ps1` escribe donde diga el humano | A favor del paquete: la carpeta la nombra el humano | Provisional |
| 4 | NTV: quien ejecuta no cambia el BATON | `continuidad-de-sesion`: actualizar el BATON al cerrar | A favor de `continuidad-de-sesion` | Provisional |
| 5 | NTV: sin carpetas vacias | ADR-0007: este root muestra el arbol completo | A favor del ADR-0007, solo en este root. En los demas proyectos coinciden | Resuelta por el ADR |
| 6 | PSM: push forzado prohibido | `git-staging-explicito`: permite `--force-with-lease` en la rama propia | A favor de `git-staging-explicito` | Provisional |
| 7 | AI_behavior: no vaciar temporales sin permiso | `intercambio-con-ia`: vaciar la carpeta si tiene un unico dueno y no guarda evidencia | A favor de `intercambio-con-ia` | Provisional |
| 8 | AI_behavior se define como perfil, no como skill | `forma-de-trabajo` lo resume en una skill | A favor de la skill, como CANDIDATO | Provisional |

**Propuesta anotada, sin aplicar.** Los documentos de origen piden revisar el metodo cada cinco pedidos,
y Pablo propuso revisar las skills cada diez. Conviene una sola revision. Se retoma cuando Pablo conteste
la contradiccion 1.

## Material leido que no cuenta entre las 45

- La skill larga de roadmap del proyecto C, con las 18 secciones: mismo motivo que el conflicto 3.
- Una guia de diagramas y una evaluacion de skills externas del proyecto C: no proponen un cambio a estas skills.
- Las ideas sin ficha de los proyectos A, B y C: siguen siendo ideas de esos proyectos.

## Limites

- Las descripciones de las doce skills no cambiaron, porque sus casos de activacion hay que correrlos antes.
  Las reglas nuevas actuan solo si la skill ya se activa por su descripcion. Las mecanicas rigen siempre.
- Varias propuestas eran duplicados entre si o versiones anteriores de otra. Comparten linea y se citan juntas.
