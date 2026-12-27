---
name: baton-transversal
description: Prepare a project-specific self-contained blank-actor intake and verify receiver understanding without expanding authority.
version: 1.0.0
---
# BATON — Blank Actor Bootstrap
Fecha: 2026-12-13. Skill transversal.

## 00 — Misión y distinción
BATON permite que HUMAN, IA nueva, especialista o actor externo sin contexto comprenda un proyecto y pueda iniciar una transferencia segura. No es HO.1 (transferencia de tarea inmediata), MORCH (continuidad del mismo rol), MR0 (verdad de gestión), ROADMAP (dirección) ni QUESTIONS_N_A.CONSOL (definición madurada). No convierte una recomendación en autorización ni un estado reportado en verificación. Actualizar BATON solo por solicitud o autorización explícita de HUMAN; no regenerarlo en cada sesión. Consultar fecha y alcance: puede estar históricamente correcto pero operacionalmente stale.

## 01 — Cuándo usar
Actor en blanco, cambio sustancial de rol/alcance, transferencia externa autorizada o ausencia de bootstrap fiable. Para continuación rutinaria usar MORCH/HO1. Para especialista, preferir packet acotado; BATON global solo si realmente necesita todo el proyecto. Minimizar datos confidenciales; no incluir secretos, credenciales, fuentes privadas innecesarias ni copias masivas del repositorio.

## 02 — Inputs
PROJECT_ID, raíz documental y operativa, autoridad y permisos; Q&A consolidado vigente y decisiones; diccionario y contratos; roadmap, MR0, HO1, MORCH si existen; artefactos/evidencia actual; conflictos, riesgos y límites. Abrir fuentes autorizadas, resolver rutas y versiones; no asumir Git. Si faltan fuentes, listar faltantes y declarar RECONSTRUCTED/PARTIAL; no fabricar un histórico.

## 03 — Flujo
1. DISCOVER: identificar proyecto, destinatario, alcance, autoridad, fuentes, versiones, restricciones y lo que no debe transferirse.
2. RECONCILE: separar diseño, decisión aceptada, ejecución reportada, resultado observado, verificación y gates; usar MR0 y conflicto register. Resolver o marcar discrepancias y stale evidence; no copiar PASS de un informe incompatible.
3. COMPOSE: suficiente contexto para un actor en blanco, con capas e índice. Explicar acrónimos de dominio, propósito, no-alcance, criterios, arquitectura, relaciones, ejemplos y próxima acción; enlazar contratos originales. No duplicar historias completas. Señalar ejemplos como ilustrativos.
4. SEAL: crear snapshot fechado nuevo en <DOCUMENT_ROOT>/03_CONTINUITY/BATON/<snapshot>; no sobreescribir. Mantener BATON.md, BATON.json, START_HERE.md y manifiesto de archivos (o manifest común de continuidad). Si ya existe convención autorizada, respetar mapping. Verificar referencias internas, tamaños y hashes; externas no observadas = UNKNOWN. Excluir manifest de su propio hash.
5. TRANSFER: entregar solamente al receptor autorizado, indicar read plan, scope y prohibiciones. Cuando no hay acceso local, entregar archivo descargable, no afirmar instalación.
6. VERIFY RECEIVER: probar recepción con actor realmente nuevo cuando disponible. Registrar respuesta y scope, no confundir simulación con prueba. Aceptar bootstrap solo cuando comprensión suficiente, riesgos y próxima acción estén demostrados. No autorizar ejecución por haber leído BATON.

## 04 — Plantilla BATON.md
```
PROJECT_ID=
SNAPSHOT_ID=
PREVIOUS_SNAPSHOT=
CREATED_AT_WITH_ZONE=
DOCUMENT_ROOT=
DEVELOPMENT_ROOT=
HANDOFF_FROM=
HANDOFF_TO=
AUTHORITY_SOURCE=
SOURCE_COVERAGE=
## 01 Identidad: qué es, qué no es, propósito
## 02 Contexto, stakeholders, roles y autoridad
## 03 Definiciones, términos y diccionario
## 04 Requerimientos, restricciones y criterios de aceptación
## 05 Arquitectura, interfaces, métodos y casos de uso
## 06 Decisiones vigentes y razones; referencias Q&A
## 07 Estado: observado, reportado, desconocido y stale
## 08 Evidencia y artefactos, alcance y versiones
## 09 Gates, riesgos, contradicciones y limitaciones
## 10 Próximo DAG, nodo elegible, autorizaciones y stop rules
## 11 Read plan mínimo y referencias a HO1/MR0/MORCH/ROADMAP
## 12 Prohibiciones y protección de datos
## 13 Prueba de recepción y criterio de transferencia
```
BATON.json representa IDs, rutas, estados, autoridad, evidencia, read plan, gates, DAG y conflictos; no volcar narrativa completa. START_HERE indica archivos mínimos, referencias a contratos y respuesta requerida. Los campos no aplicables se justifican; desconocidos no se rellenan por inferencia.

## 05 — Respuesta del receptor
```
PROJECT_ID=
BATON_SNAPSHOT_OBSERVED=
BOOTSTRAP_STATUS=PASS|PARTIAL|BLOCKED
OBJECTIVE_AND_NON_SCOPE=
DECISIONS_AND_CONSTRAINTS=
AUTHORITY_OBSERVED=
REPORTED_VS_VERIFIED_STATE=
CURRENT_GATES=
CONFLICTS_AND_MISSING_EVIDENCE=
NEXT_SAFE_DAG=
STOP_IF=
AUTHORIZED_ACTION=
RECEIVER_TEST_EVIDENCE=
```
El receptor debe identificar límites y no ejecutar una tarea fuera de su mandato. Si una fuente cambia tras crear BATON, usar HO1/MR0 actual y reconciliar. Un BATON puede ser válido para conocimiento conceptual y stale para runtime; distinguir ambos.

## 06 — Calidad y fallos
BAT01 identidad y aislamiento correctos; BAT02 autoridad explícita; BAT03 propósito y no-alcance; BAT04 decisiones trazables; BAT05 estado y evidencia separados; BAT06 gates y conflictos visibles; BAT07 next DAG y stop rules; BAT08 read plan acotado; BAT09 archivos/hashes válidos; BAT10 privacidad; BAT11 prueba real del receptor (o NOT_EXECUTED); BAT12 preservar históricos y actualización autorizada. No declarar PASS con faltantes obligatorios. Entregar PARTIAL útil y lista de fuentes ausentes. No crear una fuente canónica paralela sin autorización.
## Contrato transversal de evidencia y aceptación

Aplicar `CONTINUITY_VALIDATOR_TRANSVERSAL_SKILL.md` cuando el dominio requiera continuidad o aceptación material. Mantener por separado: decisión (autoridad y alcance), ejecución (estado observado), evidencia (identidad y vigencia), resultado de prueba y aceptación (gate). Una transferencia, recomendación o informe no otorga autorización adicional. Un estado REPORTED_PASS no equivale a VERIFIED_WITH_SCOPE. Una prueba negativa puede esperar legítimamente un código distinto de cero; evaluar contra la expectativa predefinida de cada prueba, nunca transformar un fallo de aceptación positiva en PASS. No usar una etiqueta, cantidad de pruebas o hash aislado como prueba de corrección semántica.

Si una evidencia queda obsoleta, preservar su registro histórico e invalidar solo los controles afectados y sus dependientes; justificar qué puede reutilizarse. Una acción ya autorizada y reversible dentro del alcance puede ejecutarse sin nueva confirmación rutinaria. Las autorizaciones, políticas de plataforma y barreras de seguridad reales siguen vigentes.
