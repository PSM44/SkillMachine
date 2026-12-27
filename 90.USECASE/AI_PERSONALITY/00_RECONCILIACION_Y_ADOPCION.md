# Reconciliación de colaboración HUMAN–IA — 2026-12-15

## 00.00 — Entrega y decisión arquitectónica

Dos documentos base: AI_behavior (perfil de comportamiento) y PSM.SKILLS v5.0 (protocolo de colaboración). Cuatro módulos especializados: NTV v1.3, QA v1.0, CLEAN v2.0 y MANDATE v1.0. No se proponen seis instrucciones de carga permanente. Solo cargar módulos cuando correspondan. Los nombres fechados son archivos de distribución, no rutas instaladas ni formato Agent Skills nativo; SkillsMachine resolverá nombre estable y adaptador de carga. El mandato particular Codex 025 conserva su identidad; no forma parte de IDEAS/SKILLS_PROPOSED ni de esta biblioteca activa. Las dos Skills de gobernanza de ideas de la entrega anterior siguen siendo de dominio separado; no se reescriben aquí. 

## 01.00 — Inventario exacto de fuentes

Se abrieron los 12 adjuntos y se calcularon sus hashes. 9 contenidos únicos. Copias originales preservadas en ZIP histórico separado; ninguna modificación a los archivos suministrados.

| Fuente | Bytes | SHA-256 |
|---|---:|---|
| `00.AI_PERSONALITY.COMPLETE.txt` | 26932 | `0dd3de007cfe73758f202419f4940fc2af929960edf074b960119961b1f45894` |
| `20261204_PSM_SKILLS.md` | 22188 | `ff04b8f2e25e3d75e7b87b2a91e677f24bb6f2ab2b3657e41b95e8f57d2c1652` |
| `20261016_PSM_SKILLS.md` | 26868 | `5273fb64bd8f778a7881b6fe4932e4e6f6da6a8c069ada837bfe463b30ba509d` |
| `20261006_PSM_SKILLS.md` | 7396 | `6ea197b8558bcd0ddb5afa364b615e67b116ee4be4a2777b5fc557afab54b49b` |
| `20261213_PSM_SKILLS_v4.0.md` | 19483 | `3baae60d4d59e3e2eae18aefc852a0a9d21506fd03fb0bd2463919a9277e133f` |
| `20261018.1307_SKILLS_NTV.md` | 35545 | `015bc953939bb6621ad4b1b6341aa121728d9a31e193abf3f2f0bf4cdd643242` |
| `20261018.SKILLS_NTV.md` | 35545 | `015bc953939bb6621ad4b1b6341aa121728d9a31e193abf3f2f0bf4cdd643242` |
| `Work.AI.CLEAN_SKILLS.md` | 11499 | `4e95775360a924fc569a5660abfaac792e9acfd3e40acfc64f64c40f9b6a96ff` |
| `20261213_PSM_SKILLS_v4.0(1).md` | 19483 | `3baae60d4d59e3e2eae18aefc852a0a9d21506fd03fb0bd2463919a9277e133f` |
| `20261204_PSM_SKILLS(1).md` | 22188 | `ff04b8f2e25e3d75e7b87b2a91e677f24bb6f2ab2b3657e41b95e8f57d2c1652` |
| `SKILLS.QA.TRANSVERSAL.md` | 15589 | `77b744ab1c0cffb0fef8de7a3a01f86fca4ef2f9093130bccfe32e33a39282ca` |
| `20261018.1652_SKILLS_NTV.md` | 72031 | `9f36bd3c2ae9112241cca18ac06d508de8107fbcdb6099bac5887e4d03cfb6d7` |

Duplicados exactos: v4.0 y v4.0(1); v3.0 y v3.0(1); NTV v1.1 y 1307. No borrar rutas locales sin análisis de consumidores y grant.

## 02.00 — Trazabilidad de consolidación (por familias, no prueba exhaustiva semántica línea a línea)

| Fuente / secciones | Destino | Tratamiento |
|---|---|---|
| AI_PERSONALITY 00–15, 21–30 | AI_behavior 00–06; PSM 00–04, 10 | Preservar estilo/autoridad/veracidad, deduplicar repeticiones |
| AI_PERSONALITY 16–20, 24, 31–33 | NTV, MANDATE, PSM 11/16, AI_behavior 04–05 | Transferir método, prompts, límites, continuidad |
| AI_PERSONALITY 34–37 | AI_behavior 06 + archivo original | Histórico local SkillsMachine, no generalizar rutas, G90, typo o decisiones abiertas |
| AI_PERSONALITY 23 | AB-E01–12 | Reformular como observables, no autodeclaración YES |
| PSM 06-oct 0–16 | PSM 00–16; AI_behavior | Conservar intención, formatos y riesgo; preguntas por materialidad, no palabras gatillo |
| PSM 16-oct 00–16 | PSM v5.0 backbone 00–15, regla final 17 | Conservar contenido detallado; completar con delta 16 y ajustes acotados |
| PSM 04-dic 1–12, plantillas y apéndice inglés | PSM 00–16; AI_behavior | Derechos/deberes recíprocos, ética, error y estado; eliminar duplicación bilingüe activa; original preservado |
| PSM 13-dic 1–15 y contrato final | PSM 00–16; NTV/QA/MANDATE | Autonomía, provider neutral, PSM-D001–017, checkpoints, evidencia, privacidad, continuidad |
| NTV v1.1 00–17 | NTV v1.3 (baseline de v1.2) | Preservar método, autoridad, D1–D5, A1–A12, diagramas, CIRL precursor |
| NTV v1.2 18–27 | NTV v1.3 18–28 | Preservar CIRL, B01–B19, espejos, taxonomías y sincronización; corregir vigencia actual |
| CLEAN 0–23 | CLEAN v2.0 0–25 | Mantener procedimiento/plantillas; reforzar autorización y recuperación |
| QA 00–12 | QA v1.0 00–14 | Mantener I0–I4, L0–L3, evidencias y pruebas; añadir cobertura, causalidad, release |
| Aprobaciones y aprendizaje 020–025 + 94 reglas mapeadas previamente | PSM 16, NTV 28, QA 13, CLEAN 24, MANDATE | Integración por dominios, sin convertir dossiers en Skills activas ni afirmar todos los IDs implementados |

## 03.00 — Conflictos y resoluciones explícitas

| ID | Conflicto | Resolución |
|---|---|---|
| C01 | PSM antiguo exige confirmar plan y palabras gatillo vs autonomía aprobada | Confirmar entendimiento mediante criterios; no detener si autorización suficiente; gate real siempre vigente |
| C02 | Claude/Anthropic específicos vs portabilidad | Agente/proveedor aplicable; no derogar políticas superiores |
| C03 | AI_PERSONALITY rutas Windows/locales vs WSL y multi-ROOT | Rutas nativas; ejemplos históricos solo en SkillsMachine; grant explícito |
| C04 | NTV v1.2 declara oficial/instalada y requiere aprobación adicional | Historia reportada preservada; instalación/eficacia de v1.3 no verificada; reconciliar exacta adopción |
| C05 | CLEAN permite elegibilidad y limpieza vs prohibición de borrado | Elegibilidad no autoriza; mover también requiere grant; retención y rollback |
| C06 | PSM confidencias >90% históricas sin calibración | Etiquetas cualitativas con fundamento; porcentajes solo calibrados |
| C07 | Perfil absorbe método y repo | Separar AI_behavior, PSM y módulos especializados |
| C08 | QA candidata vs evidencia de enforcement | No atribuir instalación, mantener L0–L3/I0–I4 como escalas específicas |
| C09 | Mandato en paquete de ideas | MANDATE independiente; instancias bajo flujo operacional existente |
| C10 | DSH autónomo vs costo real desconocido | Preferencia de autonomía no implica gratuidad ni permiso ilimitado |
| C11 | WBS/diagramas/formularios universales vs economía | Proporcionalidad D1; preservar contratos complejos; evitar una carpeta/script por nodo |
| C12 | NTV exige escritura solo ROOT incluso temporales | Mantener norma; workspace adicional requiere grant, no inferir excepción por herramientas |
| C13 | Read-only auditoría puede producir sidecars | Comprobar efectos, aislar en workspace autorizado, no ocultar |
| C14 | Versiones antiguas nombran operador y firmas | HUMAN como rol; usar identidad explícita del encargo, no imponer nombre histórico |
| C15 | PSM v2 requiere autosuficiencia y NTV tiene gran volumen | Núcleo suficiente + lectura selectiva; compilación derivada si receptor sin acceso, nunca segunda autoridad |

## 04.00 — Estado del arte consultado el 15-12-2026

- R1 OpenAI, Customization: https://learn.chatgpt.com/docs/customization/overview — distingue instrucciones duraderas, memoria, capacidades reutilizables y conexiones. Aplicación: AI_behavior y PSM son políticas/perfil, no necesariamente Skill activada por descripción; adaptadores por runtime.
- R2 OpenAI, Build skills: https://learn.chatgpt.com/docs/build-skills — carga progresiva. Aplicación: cargar módulos especializados según tarea, preservar referencia estable.
- R3 Agent Skills specification: https://agentskills.io/specification — empaquetado interoperable. Los seis MD de esta entrega son documentos fuente, no se afirma que sean paquetes SKILL.md instalables tal cual.
- R4 OpenAI, Testing Agent Skills Systematically with Evals: https://developers.openai.com/blog/eval-skills — evaluar tareas y comportamiento; aplicar comparación con baseline y contraejemplos. No se afirma resultado de evaluaciones propias.
- R5 NIST AI Agent Standards Initiative, 17-02-2026: https://www.nist.gov/news-events/news/2026/02/announcing-ai-agent-standards-initiative-interoperable-and-secure — iniciativa de interoperabilidad y seguridad, no certificación de estas Skills.
- R6 Kehkashan et al., *From benchmarks to deployment: a comprehensive review of agentic AI evaluation*, Artificial Intelligence Review, 24-04-2026: https://link.springer.com/article/10.1007/s10462-026-11571-0 — la evaluación de capacidad debe considerar operación, seguridad, costo y mantenibilidad; no basta test binario.
- R7 *What Moves the Pareto Frontier in Tool-Using Agents? A Compute-Aware Study of ReAct Variants*, ACL 2026: https://aclanthology.org/2026.acl-srw.82/ — presupuesto de tokens y desempeño; su alcance experimental no demuestra ahorro en nuestros harnesses.
- R8 *Survey on Evaluation of LLM-based Agents*, 20-03-2025: https://arxiv.org/abs/2503.16416 — brechas en costo, seguridad y robustez.
- R9 NIST, Summary Analysis of Responses to the RFI Regarding Security Considerations for AI Agents (2026): https://www.nist.gov/publications/summary-analysis-responses-request-information-regarding-security-considerations-ai — evidencia de trabajo vigente de seguridad; distinguir recomendaciones de enforcement real.

Se revisaron resultados y resúmenes disponibles, no todos los textos completos ni una revisión sistemática. Referencias históricas de NTV y QA se mantienen como antecedentes a su fecha; no se reconfirma la vigencia de cada una. Las propuestas de arquitectura son nuestras, no requisitos prescritos por esos trabajos.

## 05.00 — Alternativas y adopción

A. Dos documentos monolíticos: fácil distribución, mayor carga y acoplamiento; no recomendado para ejecución permanente.
B. Dos base + módulos especializados (entrega): equilibrio entre control y contexto. Requiere índice y resolución de referencias. Recomendado.
C. Políticas como código + adaptadores por proveedor: mejor enforcement, mayor esfuerzo; incorporar gradualmente después de pruebas, no reemplaza documentación.
D. Una Skill por regla: granular pero genera activaciones, colisiones y mantenimiento; no recomendado.

1. Conservar originales y sus referencias; comprobar catálogo local/SkillsMachine y dependencias. 2. Adoptar AI_behavior y PSM como fuentes únicas de su dominio. 3. Reconciliar NTV/QA/CLEAN/MANDATE por identidad, no instalar paralelos; revisar si MANDATE amplía una Skill existente. 4. Generar adaptadores mínimos por host, p.ej. AGENTS.md, instrucciones del workspace, o Skill con SKILL.md y referencias, solo si está soportado y autorizado. 5. Ejecutar evals comparativos, casos de activación/no activación, positivos/negativos, rutas, cuota, interrupción, falsas completitudes y casos reales reservados. 6. Aprobar texto/ubicación, promover, verificar descubrimiento/carga/aplicación y rollback. 7. Archivar versiones superseded sin borrar por hash solamente.

No instalar esta revisión con un mandato de desarrollo E_T. MORCH prepara; SkillsMachine administra distribución autorizada; HUMAN decide. RORCH aplica la versión efectiva, no cambia política.

## 06.00 — Pruebas y límites de la entrega

Verificación documental: lectura de adjuntos, hashes, detección de duplicados, construcción de seis archivos, comprobación de bloques de código y ZIP/manifest. Las tablas de evals son diseños, no pruebas de comportamiento ejecutadas. No se ha comprobado compatibilidad live, carga, enforcement, mejora de tokens, distribución inter-ROOT, totalidad semántica línea a línea ni revisión por otro agente independiente. No se ha inspeccionado el catálogo local ni modificado el sistema del usuario. Ningún estado de instalación se hereda de encabezados históricos. Las reglas aprobadas se consolidan; se distingue aprobación de principios de adopción exacta de una revisión y autorización de escritura.

## 07.00 — Mapa de los 94 IDs históricos aprobados como propuestas de mejora

Referencias de destino por grupo; no certifica implementación ni equivalencia individual de cada regla. Los dossiers originales mantienen sus IDs y detalle; no convertirlos en Skills activas. RM-D026/027 y demás especializaciones de ROADMAP/continuidad/datos requieren reconciliación de sus propios documentos antes de promoción. No cambiar su ownership.

| ID | Resumen histórico | Dossier | Destino candidato |
|---|---|---|---|
| RM-D001 | runtime OS | SP-20261215-002 | PSM5-010; NTV §05/08/28; CLEAN §24 |
| RM-D002 | canonical resolution | SP-20261215-002 | PSM5-010; NTV §05/08/28; CLEAN §24 |
| RM-D003 | no raw Windows in POSIX | SP-20261215-002 | PSM5-010; NTV §05/08/28; CLEAN §24 |
| RM-D004 | component containment | SP-20261215-002 | PSM5-010; NTV §05/08/28; CLEAN §24 |
| RM-D005 | allowlist | SP-20261215-002 | PSM5-010; NTV §05/08/28; CLEAN §24 |
| RM-D006 | default-deny new dirs | SP-20261215-002 | PSM5-010; NTV §05/08/28; CLEAN §24 |
| RM-D007 | symlink junction reparse | SP-20261215-002 | PSM5-010; NTV §05/08/28; CLEAN §24 |
| RM-D008 | PUA wrong separators | SP-20261215-002 | PSM5-010; NTV §05/08/28; CLEAN §24 |
| RM-D009 | pre-effects inventory | SP-20261215-002 | PSM5-010; NTV §05/08/28; CLEAN §24 |
| RM-D010 | post delta | SP-20261215-002 | PSM5-010; NTV §05/08/28; CLEAN §24 |
| RM-D011 | no auto cleanup | SP-20261215-002 | PSM5-010; NTV §05/08/28; CLEAN §24 |
| RM-D012 | gate bound artifact | SP-20261215-005 | PSM5-008/009; QA §13 |
| RM-D013 | tree/exe hash | SP-20261215-005 | PSM5-008/009; QA §13 |
| RM-D014 | invalidate evidence | SP-20261215-005 | PSM5-008/009; QA §13 |
| RM-D015 | source staged distributed | SP-20261215-005 | PSM5-008/009; QA §13 |
| RM-D016 | no PASS with mandatory failed/unknown | SP-20261215-005 | PSM5-008/009; QA §13 |
| RM-D017 | expected vs observed | SP-20261215-005 | PSM5-008/009; QA §13 |
| RM-D018 | negative gates | SP-20261215-005 | PSM5-008/009; QA §13 |
| RM-D019 | durable checkpoints | SP-20261215-003 | PSM5-007; MANDATE §04; NTV §28 |
| RM-D020 | last command exit | SP-20261215-003 | PSM5-007; MANDATE §04; NTV §28 |
| RM-D021 | recover active processes | SP-20261215-003 | PSM5-007; MANDATE §04; NTV §28 |
| RM-D022 | preserve unpublished changes | SP-20261215-003 | PSM5-007; MANDATE §04; NTV §28 |
| RM-D023 | transfer pending invalidated | SP-20261215-003 | PSM5-007; MANDATE §04; NTV §28 |
| RM-D024 | no restart on executor switch | SP-20261215-003 | PSM5-007; MANDATE §04; NTV §28 |
| RM-D025 | provider-neutral quota resilience | SP-20261215-003 | PSM5-007; MANDATE §04; NTV §28 |
| RM-D026 | link USE_CASE | SP-20261215-004 | PSM §04; MANDATE §02; ROADMAP/USE_CASE specialization pending |
| RM-D027 | module to acceptance criterion | SP-20261215-004 | PSM §04; MANDATE §02; ROADMAP/USE_CASE specialization pending |
| RM-D028 | technical vs functional | SP-20261215-004 | PSM5-001/008/009; MANDATE §02/06 |
| RM-D029 | no count-only closure | SP-20261215-004 | PSM5-001/008/009; MANDATE §02/06 |
| RM-D030 | no adapting goals to defects | SP-20261215-004 | PSM5-001/008/009; MANDATE §02/06 |
| RM-D031 | technical publish vs HUMAN UAT | SP-20261215-004 | PSM5-001/008/009; MANDATE §02/06 |
| RM-D032 | executor-independent objectives | SP-20261215-004 | PSM5-001/008/009; MANDATE §02/06 |
| RM-D033 | no repeat valid evidence unjustified | SP-20261215-003 | PSM5-007/010; NTV §09/28 |
| RM-D034 | no rebuild validated identity | SP-20261215-003 | PSM5-007/010; NTV §09/28 |
| RM-D035 | Git only if exists authorized | SP-20261215-003 | PSM5-007/010; NTV §09/28 |
| RM-D036 | hashes alternative | SP-20261215-003 | PSM5-007/010; NTV §09/28 |
| RM-D037 | read on demand | SP-20261215-003 | PSM5-007/010; NTV §09/28 |
| RM-D038 | single integration owner | SP-20261215-003 | NTV §03/28; MANDATE §02 |
| RM-D039 | write conflict control | SP-20261215-003 | NTV §03/28; MANDATE §02 |
| RM-D040 | HUMAN strategy changes | SP-20261215-001 | PSM5-003; MANDATE §01 |
| GOV-D001 | MORCH strategic documentation | SP-20261215-001 | PSM5-003/004/009; NTV §28; MANDATE §01/04 |
| GOV-D002 | executor development and operation | SP-20261215-001 | PSM5-003/004/009; NTV §28; MANDATE §01/04 |
| GOV-D003 | technical evidence not strategic acceptance | SP-20261215-001 | PSM5-003/004/009; NTV §28; MANDATE §01/04 |
| GOV-D004 | HUMAN CONTINUITY read-only | SP-20261215-001 | PSM5-003/004/009; NTV §28; MANDATE §01/04 |
| GOV-D005 | operational checkpoints in evidence | SP-20261215-001 | PSM5-003/004/009; NTV §28; MANDATE §01/04 |
| GOV-D006 | MORCH formal HO1 | SP-20261215-001 | PSM5-003/004/009; NTV §28; MANDATE §01/04 |
| GOV-D007 | no executor ROADMAP North Star changes | SP-20261215-001 | PSM5-003/004/009; NTV §28; MANDATE §01/04 |
| GOV-D008 | write authorization by role operation mandate | SP-20261215-001 | PSM5-003/004/009; NTV §28; MANDATE §01/04 |
| GOV-D009 | root hygiene does not override authority | SP-20261215-001 | PSM5-003/004/009; NTV §28; MANDATE §01/04 |
| GOV-D010 | no governance duplicates | SP-20261215-001 | PSM5-003/004/009; NTV §28; MANDATE §01/04 |
| GOV-D011 | artifact identity evidence | SP-20261215-001 | PSM5-003/004/009; NTV §28; MANDATE §01/04 |
| GOV-D012 | MORCH reconcile | SP-20261215-001 | PSM5-003/004/009; NTV §28; MANDATE §01/04 |
| PIF-D001 | actual product capability | SP-20261215-004 | PSM5-001/008/009; MANDATE §02/06; QA §13 |
| PIF-D002 | administrative scripts not production | SP-20261215-004 | PSM5-001/008/009; MANDATE §02/06; QA §13 |
| PIF-D003 | DAG not files per task | SP-20261215-004 | PSM5-001/008/009; MANDATE §02/06; QA §13 |
| PIF-D004 | documented test not executed | SP-20261215-004 | PSM5-001/008/009; MANDATE §02/06; QA §13 |
| PIF-D005 | prototype not integrated | SP-20261215-004 | PSM5-001/008/009; MANDATE §02/06; QA §13 |
| PIF-D006 | physical usable deliverables | SP-20261215-004 | PSM5-001/008/009; MANDATE §02/06; QA §13 |
| PIF-D007 | test distributed artifact | SP-20261215-004 | PSM5-001/008/009; MANDATE §02/06; QA §13 |
| PIF-D008 | reconcile product identity | SP-20261215-004 | PSM5-001/008/009; MANDATE §02/06; QA §13 |
| PIF-D009 | no governance by executor | SP-20261215-004 | PSM5-001/008/009; MANDATE §02/06; QA §13 |
| PIF-D010 | counts not sufficient progress | SP-20261215-004 | PSM5-001/008/009; MANDATE §02/06; QA §13 |
| EXEC-D001 | two no-progress iterations trigger review | SP-20261215-009 | PSM5-007/008/011; MANDATE §02/04/06; NTV §28 |
| EXEC-D002 | no equivalent prompts repeated | SP-20261215-009 | PSM5-007/008/011; MANDATE §02/04/06; NTV §28 |
| EXEC-D003 | real capability gates | SP-20261215-009 | PSM5-007/008/011; MANDATE §02/04/06; NTV §28 |
| EXEC-D004 | report from results | SP-20261215-009 | PSM5-007/008/011; MANDATE §02/04/06; NTV §28 |
| EXEC-D005 | historical evidence bound | SP-20261215-009 | PSM5-007/008/011; MANDATE §02/04/06; NTV §28 |
| EXEC-D006 | contradiction invalidates acceptance | SP-20261215-009 | PSM5-007/008/011; MANDATE §02/04/06; NTV §28 |
| EXEC-D007 | prove write and execution | SP-20261215-009 | PSM5-007/008/011; MANDATE §02/04/06; NTV §28 |
| EXEC-D008 | reproduce tool blockers | SP-20261215-009 | PSM5-007/008/011; MANDATE §02/04/06; NTV §28 |
| EXEC-D009 | no redefining done | SP-20261215-009 | PSM5-007/008/011; MANDATE §02/04/06; NTV §28 |
| EXEC-D010 | change model by observed defects | SP-20261215-009 | PSM5-007/008/011; MANDATE §02/04/06; NTV §28 |
| CV-D021 | explicit validator coverage | SP-20261215-005 | PSM5-007/008/010; QA §13; NTV §28 |
| CV-D022 | scoped PASS not integral | SP-20261215-005 | PSM5-007/008/010; QA §13; NTV §28 |
| CV-D023 | inventory present vs verified features | SP-20261215-005 | PSM5-007/008/010; QA §13; NTV §28 |
| CV-D024 | separate information logic structure presentation | SP-20261215-005 | PSM5-007/008/010; QA §13; NTV §28 |
| CV-D025 | critical module change review | SP-20261215-008 | PSM5-007/008/010; QA §13; NTV §28 |
| CV-D026 | reconcile useful changes on restore | SP-20261215-008 | PSM5-007/008/010; QA §13; NTV §28 |
| CV-D027 | subagent invoked not complete | SP-20261215-003 | PSM5-007/008/010; QA §13; NTV §28 |
| CV-D028 | interrupted process reconciliation | SP-20261215-003 | PSM5-007/008/010; QA §13; NTV §28 |
| CV-D029 | causal mutations | SP-20261215-006 | PSM5-007/008/010; QA §13; NTV §28 |
| CV-D030 | absence of discrepancy requires actual comparison | SP-20261215-005 | PSM5-007/008/010; QA §13; NTV §28 |
| RESOURCE-D001 | classify marginal cost and quota | SP-20261215-010 | PSM5-005/006/007/012; MANDATE §04/05; NTV §28 |
| RESOURCE-D002 | prioritize complex reasoning for paid agent | SP-20261215-010 | PSM5-005/006/007/012; MANDATE §04/05; NTV §28 |
| RESOURCE-D003 | delegate mechanical tasks when beneficial | SP-20261215-010 | PSM5-005/006/007/012; MANDATE §04/05; NTV §28 |
| RESOURCE-D004 | DSH autonomous by default | SP-20261215-010 | PSM5-005/006/007/012; MANDATE §04/05; NTV §28 |
| RESOURCE-D005 | one reproducible ticket | SP-20261215-010 | PSM5-005/006/007/012; MANDATE §04/05; NTV §28 |
| RESOURCE-D006 | batch independent execution | SP-20261215-010 | PSM5-005/006/007/012; MANDATE §04/05; NTV §28 |
| RESOURCE-D007 | avoid polling | SP-20261215-010 | PSM5-005/006/007/012; MANDATE §04/05; NTV §28 |
| RESOURCE-D008 | checkpoint prior to handoff | SP-20261215-010 | PSM5-005/006/007/012; MANDATE §04/05; NTV §28 |
| RESOURCE-D009 | verify receipt | SP-20261215-010 | PSM5-005/006/007/012; MANDATE §04/05; NTV §28 |
| RESOURCE-D010 | measure HUMAN time | SP-20261215-010 | PSM5-005/006/007/012; MANDATE §04/05; NTV §28 |
| RESOURCE-D011 | no lowering gates | SP-20261215-010 | PSM5-005/006/007/012; MANDATE §04/05; NTV §28 |
| RESOURCE-D012 | unknown cost explicit | SP-20261215-010 | PSM5-005/006/007/012; MANDATE §04/05; NTV §28 |
