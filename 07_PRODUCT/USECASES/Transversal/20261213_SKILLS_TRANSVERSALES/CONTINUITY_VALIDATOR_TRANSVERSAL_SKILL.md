---
name: continuity-validator
version: 1.0.0
description: Define deterministic checks and independent semantic reconciliation for project continuity and release evidence; fail closed on unresolved mandatory failures.
---
# CONTINUITY_VALIDATOR — Transversal Assurance Contract
Fecha: 2026-12-13. Skill de especificación y ejecución de validaciones cuando existen herramientas; no es un programa instalado ni certificación automática.

## 00 — Propósito
Evitar falsos PASS, pérdida de contexto, mezcla de proyectos, evidencia stale y transferencias sin autoridad. Aplicable a software, finanzas, operaciones, contratos y otros proyectos. Validar documentos, afirmaciones, artefactos y alcance; distinguir integridad de bytes, equivalencia semántica, corrección del resultado, independencia y autorización. Un hash prueba correspondencia de bytes, no verdad del contenido.

## 01 — Autoridad, inputs y alcance
PROJECT_ID, raíz documental y raíz de trabajo, snapshot/puntero canónico, política de autorización, Q&A/contratos/roadmap aplicables, MR0/HO1/MORCH/BATON según tarea, inventario y manifest, evidencia primaria, identidad de artefacto/validador, requisitos y criterios predefinidos. No inferir una ruta o permiso. Leer fuentes mínimas suficientes y ampliar solo por conflicto/alcance. Comprobar datos sensibles y path containment; no abrir rutas externas o ejecutar comandos no autorizados. No exigir archivos no aplicables a una actividad trivial; justificación y alcance de N/A deben quedar registrados antes de aceptar.

## 02 — Modelo de estados
- DECISION_STATUS: PROPOSED, OPEN, ACCEPTED, REJECTED, SUPERSEDED, DEPRECATED, CONFLICT, UNKNOWN.
- EVIDENCE_STATUS: DIRECT_SOURCE, RECONSTRUCTED, REPORTED, VERIFIED_WITH_SCOPE, NOT_VERIFIED, MISSING, STALE, CONFLICT.
- EXECUTION_STATUS: NOT_STARTED, IN_PROGRESS, COMPLETED_REPORTED, COMPLETED_OBSERVED, FAILED, BLOCKED, INTERRUPTED, UNKNOWN.
- CHECK_STATUS: PASS, FAIL, NOT_EXECUTED, UNKNOWN, NOT_APPLICABLE.
- GATE_STATUS: PASS, FAIL, PARTIAL, BLOCKED, OPEN, INVALIDATED.
- RELEASE_STATUS: NOT_PUBLISHED, STAGED, PUBLISHED_REPORTED, PUBLISHED_OBSERVED, ACCEPTED_WITH_SCOPE, REJECTED, ROLLED_BACK, UNKNOWN.
- BOOTSTRAP_STATUS: PASS, PARTIAL, BLOCKED; distinto de OPERATIONAL_READINESS y AUTHORIZED_ACTION.
No cambiar etiquetas de registros previos; mapear terminología antigua conservando valor original. Una prueba puede verificar un alcance sin aprobar todo el proyecto.

## 03 — Identidad de evidencia
```
EVIDENCE_ID=
PROJECT_ID=
CLAIM_ID=
REQUIREMENT_ID=
DECISION_AUTHORITY_REF=
SOURCE_IDENTITY=
ARTIFACT_IDENTITY=
VALIDATOR_IDENTITY=
EXECUTION_ID=
OBSERVED_AT_WITH_ZONE=
EXPECTED_RESULT=
EXPECTED_EXIT_CODE_IF_APPLICABLE=
OBSERVED_RESULT=
OBSERVED_EXIT_CODE_IF_APPLICABLE=
SCOPE=
LIMITATIONS=
INDEPENDENCE_LEVEL_OBSERVED=
EVIDENCE_PATH=
EVIDENCE_SHA256_IF_APPLICABLE=
VALIDITY_STATUS=
```
Fuente identidad puede ser hash, revision ID, versión contractual, transacción o registro firmado según dominio. Manifiesto incluye algoritmo, root, path relativo, bytes, hash, role, required y scope; externos no verificados se registran aparte. No seguir symlink o path traversal fuera de autorización. Excluir manifest/hash-list de su propio hash; si se firma el manifest, firma separada con identidad comprobada. No confundir JSON declarativo con observación. Preservar logs originales, no editar histórico para que cuadre.

## 04 — Reglas mecánicas mínimas
CV01: identidad proyecto, ámbito y root únicos; no importar estado de otro proyecto.
CV02: archivos obligatorios del contrato existen, tipo y ruta correctos; dirs no cuentan como archivos.
CV03: manifest sintáctico, rutas únicas, no traversal, hashes/tamaños reales; no self-reference.
CV04: referencias internas resolubles; externas desconocidas explícitas; autoridad y scope confirmados.
CV05: consistencia de snapshot IDs, previous links, source/build/artifact/validator fingerprints.
CV06: Q&A IDs únicos por tema, revisiones rastreables, decisiones aceptadas con autoridad y supersession explícito; comprobar cobertura acumulada sin pérdida de requisitos.
CV07: reconciliar reportes, conteos, unidades, totales, versiones y períodos; diferenciar inventarios lógicos/físicos. No sumar poblaciones solapadas.
CV08: comprobar obligatoriedad y expectativas de cada control; positivo obligatorio con fallo/no ejecución/unknown/stale bloquea PASS. N/A requiere fundamento verificable y autorización si implica cambio de alcance.
CV09: comparar gate reportado con resultados reales y prerequisitos; rechazar PASS + fallo obligatorio. Prueba negativa que espera rechazo puede pasar solo si el rechazo se demuestra.
CV10: validar vigencia, dependencia e invalidación; evidencia de fuente distinta o revisión previa no certifica automáticamente artefacto final. Revalidar afectados y dependientes.
CV11: comparar aceptación y publicación; archivo existente o desplegado no equivale a aceptado. Verificar artefacto real posterior al release cuando el contrato lo exige.
CV12: estado de ejecución, logs, tiempos y exit codes; no contar plan, proceso iniciado o fixture sintético como operación real no probada.
CV13: permisos/autoridad vigentes, prohibiciones y stop rules; continuidad no concede autorización.
CV14: verificar checkpoint y next DAG; aciclicidad del DAG cuando contrato lo exige, dependencias y nodo elegible; no marcar bloqueados como cerrados.
CV15: detectar escrituras simultáneas, código modificado después del build, procesos inconclusos y pérdida de cambios; preservar evidencia y working state antes de intervenir.
CV16: revisar privacidad y mínima información; no persistir secretos en reports o manifest.
CV17: validación semántica independiente: derivar expectativas de fuente/contrato; verificar identidades y valores, no solo counts. Registrar independencia real y límites.
CV18: prueba de recepción real si se exige; distinguir simulación, callback, interacción y ejecución real.
CV19: coherencia terminal, archivos/enlaces existentes y verificación de cifras; cobertura y límites explícitos.
CV20: negativos y regresiones: demostrar que detector rechaza defectos reales, no solo que aprueba caso feliz. Mantener pruebas históricas.

## 05 — Gate fail-closed
```
for each applicable mandatory requirement:
    resolve expected criterion and authority
    verify actual evidence identity, integrity, scope and freshness
    compare observed vs expected using domain-appropriate method
    record PASS only if demonstrated
if any mandatory check is FAIL, NOT_EXECUTED, UNKNOWN or stale:
    integral_acceptance = FAIL or BLOCKED (explain exact condition)
elif unresolved material conflict or invalid prerequisite:
    integral_acceptance = BLOCKED
else:
    integral_acceptance = PASS_WITH_DEFINED_SCOPE
```
Este pseudocódigo expresa contrato, no ejecución de herramienta. No aplicar automáticamente exit 0 a toda prueba: un test negativo puede esperar rechazo o código específico. El release gate positivo sí debe cumplir su criterio predefinido; exit 1 no puede certificarse como PASS salvo que el contrato original defina ese resultado como éxito (no redefinirlo tras fallar). No mutar artefactos originales para que pasen. Si la condición no es automatizable, revisión independiente documentada; lo no verificado sigue abierto. No rebajar criterios para cerrar.

## 06 — RED/GREEN, mutación e invalidación
Ejecutar RED contra caso conocido defectuoso; GREEN contra caso corregido; casos negativos en copias desechables dentro de scope, rehash cuando sea necesario para probar semántica y no solo detección de bytes. Casos mínimos cuando aplican: falta archivo, hash alterado, manifest incompleto, ruta fuera de root, mezcla de PROJECT_ID, fuente/artefacto stale, PASS + fallo obligatorio, cambio sin autoridad, pérdida de requisito vigente, total inconsistente, etapa de fuente presentada como binario, falsa ejecución de prueba, gate dependiente inválido. Guardar comandos/observaciones/resultados reales. No contar controles como mutaciones ni enumeración como prueba ejecutada.
Cuando cambia input, criterio, validador, implementación o artefacto, calcular alcance de impacto y dependientes; preservar pruebas históricas, marcar stale/invalidation, revalidar afectados. Reusar prueba solo con identidad y justificación de que el cambio no altera su alcance. En documentos/finanzas, versiones de contrato, modelo, datos, período y autorización cumplen función análoga a build hash.

## 07 — Implementación por niveles
L0 manual estructurado: controles de autoridad, evidencia, conflictos y matriz; no requiere código.
L1 determinista local: JSON parse, inventario, SHA-256, rutas, conteos, IDs, referencias, DAG, estados y gate. Herramientas estándar existentes, sin nuevas dependencias por defecto. Emitir JSON y reporte humano. Un validador real debe devolver no cero ante fallo obligatorio o imposibilidad de verificación obligatoria; registrar código y alcance.
L2 validadores de dominio: reconstrucción independiente de valores, reglas, cálculos, contratos, reconciliaciones y artefactos finales. Determinismo cuando posible; juicio especializado explícito cuando necesario. Una IA puede sugerir detecciones, no ser única autoridad sobre sus propios outputs.
L3 recepción/operación independiente: prueba en sesión/actor/entorno real con separación acorde al riesgo. No confundir separación de roles con independencia física/runtime. No introducir servicios, infraestructura o nuevos permisos solo para declarar compliance.

## 08 — Reporte mínimo
```
PROJECT_ID=
SNAPSHOT_ID=
VALIDATION_SCOPE=
SOURCE_AND_ARTIFACT_IDENTITIES=
CHECKS_EXPECTED=
CHECKS_EXECUTED=
CHECKS_PASSED=
CHECKS_FAILED=
CHECKS_NOT_EXECUTED=
CHECKS_UNKNOWN=
CHECKS_NOT_APPLICABLE_WITH_REASON=
CONFLICT_REGISTER=
STALE_EVIDENCE=
INVALIDATED_GATES=
NEGATIVE_TESTS_EXECUTED=
NEGATIVE_TESTS_DETECTED=
EVIDENCE_PATHS=
AUTHORITY=
BLOCKERS=
INTEGRAL_ACCEPTANCE=
NEXT_SAFE_ACTION=
```
Cada check debe incluir ID, requisito, mandatory, expected, observed, result, scope, evidence, validator identity y razón N/A. Reconciliar conteos sin duplicación: expected = PASS + FAIL + NOT_EXECUTED + UNKNOWN + N/A si cada check tiene un resultado terminal único. Ejecutado se mide por intentos reales y se declara por separado de cantidad de checks. Nunca inventar cifras ni esconder casos múltiples en una etiqueta general.

## 09 — Integración con skills
PSM gobierna colaboración y autoridad. QUESTIONS_N_A conserva definición y cambios. MR0 consume conflictos y pruebas para readiness. HO1 transporta checkpoint y próximo nodo. MORCH aplica index-first y reconciliación. BATON entrega contexto a actor nuevo. El validador no reemplaza ninguna de estas responsabilidades ni da permiso de release. Actualizar las skills y contratos solo bajo autoridad HUMAN. Mantener esta skill separada de un futuro ejecutable; no declarar herramienta instalada o validación ejecutada por el mero hecho de entregar la especificación.
