---
name: use-case
description: Define and maintain the project-specific North Star through realistic end-state use cases, human-readable diagrams, AI-readable contracts and observable acceptance scenarios.
version: "1.0"
status: PROPOSED_FOR_HUMAN_APPROVAL
---

# SKILLS_USE_CASE — Skill transversal

CREATED_LOCAL=2026-12-13 22:22 America/Santiago  
SCOPE=ALL_PROJECTS_AND_SUBPROJECTS  
PROVIDER=AGNOSTIC  

## 00.00 — Misión

Construir y mantener la referencia funcional del producto terminado: un caso de uso realista basado en una necesidad concreta, con actores, objetivos, interacciones, datos, flujos normales y alternativos, resultados observables y criterios de aceptación.

El documento constituye el North Star funcional para HUMAN e IA. Describe el estado objetivo, no presupone que el producto ya esté implementado, autorizado para producción o certificado. Un caso de uso es distinto de una demostración ejecutada.

## 01.00 — Activación

Usar cuando HUMAN define el producto, necesita clarificar su finalidad, solicita un escenario real de utilización, modifica alcance funcional, prepara evaluación de aceptación o necesita alinear una nueva IA con el destino final.

No utilizar USE_CASE como diario de ejecución, manual técnico exhaustivo, backlog, prompt de desarrollo o certificado de release.

## 02.00 — Identidad, ubicación y nomenclatura

Resolver PROJECT_ID, PROJECT_ROOT, DOCUMENT_ROOT y zona horaria desde evidencia y decisiones HUMAN.

Carpeta: `<DOCUMENT_ROOT>/00_HUMAN/USE_CASE`.

Nombre exacto: `yyyymmdd.hhmm_USECASE_<Project>.md`.

Crear **un documento integral por revisión y proyecto**, no un conjunto de archivos por diagrama. Incluir los diagramas en el mismo Markdown. Mantener versiones históricas; no sobrescribir por defecto. Fecha/hora local real de creación, no fecha inventada de un evento histórico. Si hay colisión, conservar anterior y generar otra revisión en un minuto real distinto; no alterar fecha para simular antigüedad.

Ejemplo: `20261213.2222_USECASE_E_T.md`.

La skill transversal se denomina `SKILLS_USE_CASE.md`. La ubicación canónica la define HUMAN; para herramientas que requieren SKILL.md, utilizar adaptación compatible sin declarar instalación automática.

## 03.00 — Responsabilidad y autoridad documental

| Artefacto | Responsabilidad |
|---|---|
| USE_CASE | Uso real objetivo del producto terminado, resultado y condiciones de aceptación |
| QUESTIONS_N_A / CONSOL | Historia, acuerdos, alternativas, razonamiento y definiciones |
| DICTIONARY | Términos, siglas e identidades |
| DOCS | Contratos y especificaciones normativas |
| ROADMAP | Camino, fases, dependencias y gates |
| MR0 | Estado reconciliado y riesgos |
| HO1 | Transferencia operacional |
| MORCH | Recuperación de gobierno |
| BATON | Transferencia a actor sin contexto |
| EVIDENCE | Pruebas observadas y alcance |

USE_CASE no sustituye acuerdos ni cambia criterios unilateralmente. Conflicto entre fuentes: registrar, localizar autoridad aplicable y reconciliar con HUMAN si requiere una decisión nueva. Una revisión autorizada puede cambiar el North Star; una falla de desarrollo por sí sola no lo cambia.

## 04.00 — Principios

- Producto y escenario antes que tecnología: qué problema, quién lo usa, qué resultado necesita.
- Caso realista y específico, basado en un proceso real cuando sea posible.
- Separar ejemplo ilustrativo, fuente real, dato comprobado, requisito aprobado, propuesta y estado implementado.
- Mantener aislamiento documental por proyecto/subproyecto; interfaces externas solo en cuanto necesarias.
- No inventar datos de negocio, nombres, autorizaciones, integraciones, rutas, interfaces o cifras de rendimiento.
- No atribuir éxito real a un diagrama, simulación o descripción objetivo.
- No imponer un stack o solución técnica nueva sin aprobación.
- Distinguir MUST acordado, SHOULD propuesto y UNKNOWN/open. Identificar procedencia.
- Incluir condiciones de fallo, seguridad, ausencia de datos, recuperación y consecuencias.
- HUMAN comprende el escenario sin leer código; IA puede derivar pruebas y contrastar evidencia sin adivinar.

## 05.00 — Procedimiento operativo

1. DISCOVER: leer consolidado QUESTIONS_N_A vigente y contratos relevantes; revisar USE_CASE anterior, DICTIONARY, MR0/HO1 y evidencia solo en lo necesario. Si falta acceso, declarar cobertura parcial.
2. DEFINE: identificar beneficiario, actor principal, disparador, necesidad y resultado final; establecer límite del sistema y lo que no hace.
3. SELECT: escoger un escenario concreto representativo, preferentemente con fuente o proceso real autorizado. Identificar datos sensibles; usar referencias o fixtures cuando no conviene exponerlos.
4. MODEL: describir flujo principal con entradas, precondiciones, pasos observables, salidas, postcondiciones y autoridad. Separar acciones de usuario, sistema y actores externos.
5. CHALLENGE: incluir alternativas, fallos, conflictos, interrupciones, incertidumbre, autorización, rollback y condiciones de rechazo aplicables.
6. VISUALIZE: producir diagramas complementarios; asegurar consistencia con prosa y contratos.
7. VERIFY DESIGN: vincular criterios observables a acuerdos y requerimientos. No declarar prueba ejecutada por diseñarla.
8. RECONCILE: comparar con documento anterior, identificar cambios materiales y requerimientos afectados; conservar lo útil. No eliminar caso o criterio vigente silenciosamente.
9. REVIEW: presentar cambios y asuntos abiertos a HUMAN. No convertir propuesta en mandato.
10. PUBLISH: crear nueva versión en carpeta propia, comprobar archivo y contenido. Si no hay acceso, entregar descargable e indicar destino exacto.
11. BOOTSTRAP: actor nuevo lee USE_CASE para comprender destino; consulta QUESTIONS_N_A para acuerdos, ROADMAP para camino y MR0/HO1 para estado actual. No tomar USE_CASE como permiso de ejecución.

## 06.00 — Plantilla integral obligatoria (adaptable)

```text
# <PROJECT> — USE CASE | North Star
PROJECT_ID=
PRODUCT=
CREATED_LOCAL=
DOCUMENT_VERSION=
DOCUMENT_STATUS=
SCENARIO_TYPE=
SOURCE_COVERAGE=
IMPLEMENTATION_CERTIFICATION=
DOCUMENT_ROOT=

00 Propósito, fuentes y alcance
01 North Star: resultado final y límites
02 UC-<PROJECT>-001: caso principal
   Actor principal y secundarios
   Problema, disparador, entradas, autorización
   Precondiciones y postcondiciones (éxito y fallo)
03 Contexto y límites del sistema
04 Flujo principal paso a paso
05 Arquitectura funcional / interacciones
06 Información, entregables y ejemplos trazables
07 Flujos alternativos y manejo de fallos
08 Experiencia de HUMAN
09 Políticas y requisitos invariantes
10 Criterios de aceptación observables
11 Escenario de demostración del producto terminado
12 Estado actual separado del North Star
13 Brechas, decisiones abiertas, fuentes y control de cambios
```

Añadir casos complementarios dentro del mismo archivo si aportan cobertura; no multiplicar documentos para representar un solo caso. Los campos desconocidos se mantienen explícitos.

## 07.00 — Diagramas

Preferir Mermaid embebido en Markdown por su editabilidad, portabilidad textual y facilidad de interpretación por IA. No asumir que cualquier visor lo renderiza. Ofrecer descripción textual o tabla equivalente que conserve semántica.

Seleccionar diagramas según dominio; no es obligatorio producir todos:

| Diagrama | Pregunta que responde |
|---|---|
| Contexto / sistema | ¿Quién interactúa con qué y dónde está el límite? |
| Flujo / actividad | ¿Qué pasos, decisiones y excepciones existen? |
| Secuencia | ¿Cómo intercambian mensajes/acciones los participantes? |
| Modelo lógico de datos | ¿Qué entidades e identidades se relacionan? |
| Máquina de estados | ¿Qué transiciones válidas, fallos y recuperación existen? |
| Componentes / fronteras | ¿Qué responsabilidades, interfaces y límites existen? |
| Trazabilidad | ¿Cómo se relacionan origen, resultado y criterio? |
| Journey / interacción | ¿Qué observa y hace HUMAN? |

Como punto de partida, incluir contexto, flujo o secuencia y un diagrama específico del dominio. Añadir otros cuando aporten información distinta. Evitar diagramas decorativos, repetidos, demasiado densos o que sugieran implementación no acordada.

Reglas de calidad: IDs/etiquetas claros, dirección significativa, leyenda si hace falta, nodos y estados coherentes con texto; separar lógica conceptual de topología física. Las flechas no implican autoridad administrativa salvo que se indique. Validar sintaxis Mermaid mediante renderer si disponible; si no, declarar revisión textual, no afirmar renderizado. No depender de imágenes externas para entender el documento.

## 08.00 — Criterios de aceptación y trazabilidad

Cada criterio usa ID estable `AC-<PROJECT>-NN`, resultado observable, condición, evidencia requerida y fuente de autoridad. Vincular a requerimientos, QA_ID, contratos y prueba cuando existan; no inventar referencias.

Ejemplo genérico:

- AC-PROJECT-01: ante entrada válida autorizada, producto genera salida completa.
- AC-PROJECT-02: ante entrada incompatible, producto rechaza sin efectos no autorizados.
- AC-PROJECT-03: ante interrupción, recuperación preserva estado y evita duplicar efectos.
- AC-PROJECT-04: resultado se vincula a fuente, versión y ejecución cuando aplica.

Los ejemplos no son requisitos universales: adaptar al dominio.

Formato propuesto para escenario verificable:

```text
SCENARIO_ID=
REQUIREMENT_OR_DECISION_REF=
GIVEN=estado inicial y autoridad
WHEN=acción observable
THEN=resultado y postcondición
NEGATIVE_CASE=
EVIDENCE_REQUIRED=
ACCEPTANCE_AUTHORITY=
TEST_STATUS=NOT_EXECUTED|PASS_WITH_SCOPE|FAIL|BLOCKED|NOT_APPLICABLE
```

El número de criterios o diagramas no demuestra calidad. Diferenciar validación funcional, prueba negativa, prueba de integración y aceptación integral. No inventar umbrales cuantitativos. Reconciliar resultados con identidad de artefacto y evidencia vigente.

## 09.00 — Estado objetivo frente a estado actual

Mantener separados:

TARGET_STATE: cómo opera el producto terminado.
CURRENT_STATE: última evidencia con fecha y alcance.
GAP: diferencia observada o desconocida.
DECISION_STATUS: aprobado/propuesto/abierto/sustituido.
IMPLEMENTATION_STATUS: no evaluado, parcial, reportado, verificado dentro de alcance, fallo.
EVIDENCE_STATUS: fuente directa, reconstruido, reportado, verificado, ausente, stale.
ACCEPTANCE_STATUS: independiente del cumplimiento parcial.

Un caso de uso aprobado no equivale a un producto funcionando. Una ejecución exitosa de un fixture no equivale a todos los casos soportados. Un resultado de producción que no alcanza North Star no debe reducirlo.

## 10.00 — Mantenimiento y cierre de ciclo

Actualizar cuando cambia un objetivo, alcance, interacción, contrato funcional, criterio de aceptación o caso material. No generar una revisión por cada cambio interno de implementación sin impacto funcional.

Preservar versión anterior, cambio, fecha, autoridad, motivo, IDs afectados y efecto en ROADMAP/validación. Registrar nuevas preguntas y decisiones en QUESTIONS_N_A; MR0/HO1/MORCH absorben el nuevo estado cuando aplica. BATON se actualiza según autoridad HUMAN.

Si cambia un criterio de aceptación, invalidar evidencia afectada y revalidar. No alterar resultados históricos.

## 11.00 — Controles transversales UCQ01–UCQ20

| ID | Control |
|---|---|
| UCQ01 | Identidad y raíz documental correctas |
| UCQ02 | Archivo único, nomenclatura exacta y versionado histórico |
| UCQ03 | Necesidad concreta y escenario realista |
| UCQ04 | North Star funcional y límites claros |
| UCQ05 | Actores, autoridad y permisos explícitos |
| UCQ06 | Entradas, disparador y precondiciones |
| UCQ07 | Flujo normal completo |
| UCQ08 | Salidas y postcondiciones observables |
| UCQ09 | Alternativas y excepciones relevantes |
| UCQ10 | Seguridad, privacidad y recuperación aplicables |
| UCQ11 | Diagramas complementarios coherentes con texto |
| UCQ12 | Explicación textual equivalente y sintaxis revisada |
| UCQ13 | Criterios observables con IDs persistentes |
| UCQ14 | Trazabilidad a decisiones/contratos sin referencias inventadas |
| UCQ15 | Estado objetivo separado de evidencia operacional |
| UCQ16 | Propuestas, desconocidos y conflictos visibles |
| UCQ17 | Sin mezcla de proyectos ni datos fabricados |
| UCQ18 | Cambios respecto a versión anterior reconciliados |
| UCQ19 | Prueba de comprensión de lector humano/IA |
| UCQ20 | Existencia e integridad del archivo final verificadas |

UCQ19: lector independiente debe poder explicar propósito, caso principal, límites, resultados, fallos y criterios sin consultar chats. La ejecución real de esa prueba es distinta de diseñarla. Si no se realizó, NOT_EXECUTED.

## 12.00 — Buenas prácticas y opciones

El enfoque utiliza prácticas conocidas de casos de uso (actor, objetivo, pre/postcondiciones, flujo principal y alternativo), escenarios de aceptación Given/When/Then, modelado de contexto, diagramas de secuencia/actividad/estado y trazabilidad de requerimientos. Referencias metodológicas generales: UML de OMG, SysML de OMG para dominios de sistemas, C4 para contexto y componentes, Gherkin para escenarios observables, ISO/IEC/IEEE 29148 para ingeniería de requerimientos. No se declara conformidad normativa ni una revisión bibliográfica actualizada.

A. Markdown + Mermaid + tablas: recomendación inicial; fácil mantenimiento, IA y HUMAN leen el mismo artefacto.
B. Modelado formal UML/SysML o BPMN: evaluar cuando complejidad, contratos o stakeholders lo justifiquen; mayor costo de mantenimiento.
C. Especificaciones ejecutables (fixtures, escenarios automatizados, pruebas contractuales): vincular cuando los criterios sean suficientemente definidos; no reemplazan contexto humano.
D. Imagen renderizada adicional: solo si mejora la comunicación; mantener fuente textual autoritativa. No crear imágenes como sustituto del modelo.

Preferir A + C de manera incremental, sin agregar infraestructura innecesaria.

## 13.00 — Salida terminal

```text
PROJECT_ID=
USE_CASE_FILE=
DOCUMENT_VERSION=
SOURCE_COVERAGE=
PRIMARY_SCENARIO=
SUPPLEMENTARY_SCENARIOS=
DIAGRAMS_CREATED=
ACCEPTANCE_CRITERIA_DEFINED=
APPROVED_REQUIREMENTS_REFERENCED=
PROPOSED_REQUIREMENTS=
OPEN_DECISIONS=
VALIDATION_SCOPE=
CHECKS_EXECUTED=
CHECKS_FAILED=
RENDER_VERIFICATION=
INDEPENDENT_READER_TEST=
HUMAN_APPROVAL_REQUIRED=
BLOCKERS=
```

No inventar conteos o resultados. Entregar archivo verificable y destino. Mantener distinción entre definición del producto y aceptación operacional.

## 14.00 — Regla final

Si HUMAN e IA no pueden comprender el destino final, reproducir mentalmente el flujo real, distinguir éxito de fallo y determinar qué debe demostrarse, USE_CASE no está completo. Si comprenden el destino, eso todavía no certifica que el producto haya llegado a él.
