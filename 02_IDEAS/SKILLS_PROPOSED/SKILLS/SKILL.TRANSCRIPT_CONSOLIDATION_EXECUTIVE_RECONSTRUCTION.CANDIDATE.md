==========
CANDIDATE_META
==========
CANDIDATE_ID=CAND-SM-TRANSCRIPT-CONSOLIDATION-EXEC-RECON-001
STATUS=CANDIDATE
LOCATION=02_IDEAS/SKILLS_PROPOSED/SKILLS
SOURCE_RELOCATED_FROM=16_SOURCES/SKILLS/JobTools/SKILL_Transcript_Consolidation_Executive_Reconstruction_v1.0.0.md
RELOCATED_BY=MB-SM-075A
HUMAN_APPROVAL=PENDING
DO_NOT_CANONIZE=YES
# SKILL — TRANSCRIPT CONSOLIDATION AND EXECUTIVE RECONSTRUCTION

## 00.00 METADATA

- **SKILL_ID:** `TRANSCRIPT_CONSOLIDATION_EXECUTIVE_RECONSTRUCTION`
- **VERSION:** `1.0.0`
- **STATUS:** `CANDIDATE`
- **PRIMARY_LANGUAGE:** Spanish
- **SUPPORTED_OUTPUTS:** `.md`, `.txt`, `.docx`
- **PRIMARY_USE_CASE:** Consolidar dos o más transcripts automáticos de una misma reunión, detectar discrepancias, formular preguntas de cierre y generar un transcript ejecutivo perfeccionado con anexos de gestión.
- **DEFAULT_OUTPUT_FOR_AI:** `.md`
- **DEFAULT_OUTPUT_FOR_HUMAN_REVIEW:** `.docx`
- **OWNER_DECISION:** El usuario valida nombres, fechas, participantes, criterios de depuración y datos críticos.
- **AI_ROLE:** Reconciliar, estructurar, marcar incertidumbre y producir entregables. No inventar.

# 01.00 PURPOSE

## 01.01 Objetivo principal

Transformar múltiples transcripts automáticos, incompletos o inconsistentes de una misma reunión en:

1. diagnóstico comparativo de fuentes;
2. preguntas de validación de alto impacto;
3. transcript ejecutivo consolidado;
4. acuerdos, tareas, riesgos, bloqueos y pendientes;
5. registro explícito de datos no confirmados;
6. archivos finales orientados a lectura humana y/o ingestión por IA.

## 01.02 Problema que resuelve

Los transcripts automáticos suelen contener errores de nombres propios, cifras deformadas, frases truncadas, atribución incorrecta de voces, duplicaciones, ruido, sustituciones fonéticas y contradicciones entre plataformas.

## 01.03 Principio rector

> La calidad del resultado no se mide por cuán elegante queda el texto, sino por cuán fiel, trazable y útil resulta para gestión.

# 02.00 SCOPE

## 02.01 Incluido

- Dos o más transcripts de una misma reunión.
- Fuentes generadas por YouTube, Meetily, Teams, Zoom, Whisper u otros motores.
- Reuniones de trabajo, directorio, coordinación, seguimiento, ventas, proyectos, operaciones, legal o finanzas.
- Identificación de participantes.
- Reconciliación de nombres, cifras, proyectos y términos.
- Generación de preguntas críticas.
- Transcript ejecutivo.
- Anexos de gestión.
- Outputs en Markdown, TXT y Word.
- Marcado de incertidumbre.
- Revisión de consistencia.

## 02.02 Excluido

- Reconstrucción literal palabra por palabra desde audio cuando no existe audio disponible.
- Validación jurídica, financiera o técnica externa sin autorización explícita.
- Corrección silenciosa de datos usando conocimiento general.
- Inventar participantes, acuerdos, fechas o responsables.
- Convertir opiniones en decisiones.
- Inferir compromisos no expresados.

## 02.03 Expansiones opcionales

- Revisión directa contra audio.
- Verificación externa autorizada.
- Minuta formal.
- Matriz RACI.
- Backlog.
- Registro de decisiones.
- Exportación JSON.
- Integración con repositorio o sistema documental.

# 03.00 INPUT CONTRACT

## 03.01 Entradas mínimas obligatorias

1. Dos o más transcripts de la misma reunión.
2. Fecha declarada o aproximada.
3. Propósito general de la reunión.
4. Instrucción sobre el tipo de salida esperado.

## 03.02 Entradas recomendadas

- Hora aproximada.
- Lista de participantes.
- Expositor principal.
- Nombre de la reunión.
- Nombres canónicos de proyectos y personas.
- Instituciones relevantes.
- Criterio sobre lenguaje informal.
- Criterio sobre contenido sensible.
- Formato final.
- Nivel de detalle.

## 03.03 Formatos aceptados

- `.txt`
- `.md`
- `.docx`
- `.pdf`
- `.srt`
- `.vtt`
- texto pegado

## 03.04 Regla de integridad

Cada fuente debe conservar nombre original, fecha de carga, plataforma de origen si se conoce, timestamps disponibles y orden original. No modificar archivos fuente.

# 04.00 OUTPUT CONTRACT

## 04.01 Diagnóstico comparativo

Debe incluir cantidad de fuentes, fuente principal, fuente secundaria, cobertura, vacíos, calidad relativa, discrepancias y riesgos de falsa precisión.

## 04.02 Preguntas de cierre

Deben enfocarse en información que cambie el resultado, estar numeradas, permitir respuesta breve, ofrecer opciones cuando ayuden y admitir `NO SÉ`.

## 04.03 Transcript ejecutivo

Debe preservar el sentido, identificar participantes, eliminar ruido irrelevante, mantener cifras, marcar dudas, separar temas y distinguir diálogo de análisis.

## 04.04 Anexos de gestión

Después del transcript:

1. acuerdos y decisiones;
2. tareas por responsable;
3. fechas y compromisos;
4. riesgos;
5. bloqueos;
6. temas pendientes;
7. datos `[POR CONFIRMAR]`;
8. observaciones de control;
9. recomendaciones solicitadas.

## 04.05 Formatos por defecto

- IA: `.md`
- Humano: `.docx`
- Portabilidad: `.txt`

# 05.00 ROLE MODEL

## 05.01 Usuario / Owner

Confirma fecha, participantes, nombres, alcance, formato y datos críticos; aprueba la versión final.

## 05.02 IA / Consolidator

Revisa fuentes, compara, detecta discrepancias, formula preguntas, aplica respuestas, consolida, marca incertidumbre, genera outputs y ejecuta QA.

## 05.03 Regla de autoridad

1. respuesta explícita posterior del usuario;
2. evidencia coincidente entre fuentes;
3. fuente más completa;
4. fuente secundaria;
5. inferencia marcada;
6. nunca invención.

# 06.00 END-TO-END WORKFLOW

## 06.01 Fase 1 — Ingesta

1. Registrar archivos.
2. Confirmar que corresponden a la misma reunión.
3. Detectar fecha y duración.
4. Identificar timestamps.
5. Detectar truncamiento.
6. Mantener fuentes intactas.

### Gate

`INGESTION_GATE=PASS` cuando hay al menos dos fuentes legibles y coincidencia material de contenido.

## 06.02 Fase 2 — Perfilado de fuentes

Evaluar granularidad, continuidad, cobertura, timestamps, voces, errores fonéticos, omisiones, duplicaciones, ruido y consistencia temporal.

Clasificar como:

- `PRIMARY_SOURCE`
- `SECONDARY_SOURCE`
- `SUPPORTING_SOURCE`
- `LOW_CONFIDENCE_SOURCE`

La fuente más larga no necesariamente es la más confiable.

## 06.03 Fase 3 — Segmentación temática

Separar en conversación informal, apertura, agenda, proyectos, finanzas, ventas, legal, operaciones, personas, decisiones, tareas y cierre.

## 06.04 Fase 4 — Reconciliación

Comparar por timestamp, frase, tema, entidad, cifra, decisión y responsable.

Para cada elemento:

| Campo | Valor |
|---|---|
| Tema | Proyecto, persona, cifra o decisión |
| Fuente A | Texto observado |
| Fuente B | Texto observado |
| Coincidencia | Alta / media / baja |
| Resolución | Confirmado / elegido / por confirmar |
| Justificación | Evidencia |
| Acción | Mantener / corregir / preguntar / omitir |

Usar una versión definitiva solo cuando ambas fuentes coinciden, una es claramente superior, el usuario confirma o el contexto interno elimina razonablemente la ambigüedad. En los demás casos usar `[POR CONFIRMAR]`.

# 07.00 QUESTION GATE

## 07.01 Categorías obligatorias

### A. Identidad

- nombre de reunión;
- fecha;
- hora;
- participantes;
- expositor principal.

### B. Producto

- literal;
- ejecutivo;
- ambos.

### C. Edición

- garabatos;
- conversación informal;
- redundancias;
- anonimización.

### D. Entidades

- personas;
- proyectos;
- sociedades;
- bancos;
- instituciones;
- lugares.

### E. Datos sensibles

- cifras;
- porcentajes;
- condiciones;
- nombres de trabajadores;
- información legal;
- confidencialidad.

### F. Estructura

- acuerdos;
- tareas;
- riesgos;
- bloqueos;
- pendientes;
- formatos.

## 07.02 Priorización

- `CRITICAL`: cambia identidad, cifra, decisión o responsabilidad.
- `RECOMMENDED`: mejora claridad.
- `OPTIONAL`: preferencia de presentación.

## 07.03 Regla de no bloqueo

Si el usuario no sabe una respuesta, marcar el dato, reducir la afirmación y preservar trazabilidad.

# 08.00 EDITORIAL POLICY

## 08.01 Permitido

- eliminar saludos y conversación social;
- eliminar repeticiones;
- corregir gramática;
- ordenar intervenciones por tema;
- unir frases fragmentadas;
- quitar muletillas;
- quitar garabatos que no aporten sentido;
- resumir digresiones;
- normalizar nombres confirmados.

## 08.02 Prohibido

- cambiar el sentido;
- fabricar transiciones;
- inventar acuerdos;
- imputar intención;
- convertir ejemplos en compromisos;
- ocultar incertidumbre;
- corregir cifras sin evidencia.

## 08.03 Reorganización

Puede agruparse por tema, declarando que el transcript ejecutivo no reproduce necesariamente el orden literal de todas las intervenciones.

# 09.00 UNCERTAINTY POLICY

## 09.01 Etiqueta estándar

`[POR CONFIRMAR]`

## 09.02 Etiquetas opcionales

- `[INAUDIBLE]`
- `[FRASE INCOMPLETA]`
- `[NOMBRE POR CONFIRMAR]`
- `[MONTO POR CONFIRMAR]`
- `[FECHA POR CONFIRMAR]`
- `[RESPONSABLE POR CONFIRMAR]`

## 09.03 Prohibición

No reemplazar incertidumbre por una versión probable sin indicarlo.

# 10.00 DATA PRESERVATION POLICY

## 10.01 Cifras

Conservar íntegramente cuando el usuario lo solicite.

## 10.02 Conflictos

Si dos fuentes difieren, conservar rango o variantes y marcar `[POR CONFIRMAR]`.

## 10.03 Fechas relativas

Convertir a fecha absoluta solo si la fecha de reunión está confirmada y la referencia es inequívoca.

# 11.00 ENTITY NORMALIZATION

Normalizar personas, proyectos e instituciones solo con confirmación o evidencia clara.

Ejemplos:

- Erika
- Fran (Francisco)
- Cony (Constanza)
- Juan (Juanito)
- BCI
- Aguas del Valle
- EOL
- La Rosetta
- Be Smart
- Machalí
- La Dehesa
- San Miguel
- La Marina
- Movem

# 12.00 SPEAKER ATTRIBUTION

Formato:

```text
Mauricio:
Contenido.

Pablo:
Contenido.
```

Cuando no se pueda atribuir:

```text
Interlocutor [POR CONFIRMAR]:
Contenido.
```

# 13.00 MANAGEMENT EXTRACTION

## 13.01 Acuerdos

Registrar solo cuando exista aceptación explícita, cierre verbal, instrucción clara o decisión inequívoca.

## 13.02 Tareas

| ID | Acción | Responsable | Fecha | Estado | Evidencia |
|---|---|---|---|---|---|

## 13.03 Riesgos

Registrar riesgo, causa, impacto, mitigación mencionada y responsable cuando exista.

## 13.04 Bloqueos

Separar riesgo de bloqueo:

- Riesgo: podría ocurrir.
- Bloqueo: ya impide avanzar.

## 13.05 Pendientes

Incluir preguntas abiertas, datos faltantes, decisiones no tomadas, evidencia requerida y dependencias externas.

# 14.00 DOCUMENT STRUCTURE

## 14.01 Markdown recomendado

```markdown
# Reunión de coordinación semanal con CEO

## 00.00 Metadatos
## 01.00 Criterio editorial
## 02.00 Transcript ejecutivo
### 02.01 Tema 1
### 02.02 Tema 2
## 03.00 Acuerdos y decisiones
## 04.00 Tareas por responsable
## 05.00 Fechas y compromisos
## 06.00 Riesgos
## 07.00 Bloqueos
## 08.00 Pendientes
## 09.00 Datos por confirmar
## 10.00 Observaciones de control
```

## 14.02 Word recomendado

Misma estructura, con portada simple, numeración, tablas legibles, control de versión y encabezado de confidencialidad si aplica.

# 15.00 QUALITY ASSURANCE

## 15.01 QA semántico

Verificar nombres, fechas, proyectos, cifras, decisiones, tareas, incertidumbres y omisiones.

## 15.02 QA estructural

Verificar títulos, numeración, orden, tablas, nombres de archivo y encoding UTF-8.

## 15.03 QA visual para Word

Renderizar y revisar cortes de página, tablas partidas, encabezados huérfanos, superposición, márgenes, caracteres corruptos y páginas en blanco.

## 15.04 QA de trazabilidad

Cada dato crítico debe provenir de fuente, confirmación del usuario o inferencia explícita.

# 16.00 ACCEPTANCE CRITERIA

## 16.01 PASS

`FINAL_STATUS=PASS` cuando se procesan todas las fuentes, se aplican respuestas, se genera transcript ejecutivo, se marcan dudas, se completan anexos y QA no detecta errores materiales.

## 16.02 PASS_WITH_GAPS

Cuando el documento es utilizable pero quedan datos no confirmados explícitos.

## 16.03 FAIL

Cuando las fuentes no corresponden a la misma reunión, son ilegibles, están demasiado truncadas o se generó contenido inventado.

# 17.00 ERROR HANDLING

- Archivo ilegible: continuar con los demás y marcar omisión.
- Duraciones distintas: detectar fuente incompleta.
- Fechas contradictorias: preguntar y usar confirmación del usuario.
- Nombres contradictorios: preguntar o usar `[NOMBRE POR CONFIRMAR]`.
- Cifras contradictorias: conservar variantes y marcar.
- Exceso de ruido: producir transcript ejecutivo e informar que no equivale a literal.

# 18.00 FILE NAMING

Convención:

```text
YYYYMMDD_<TIPO_REUNION>_<OUTPUT>_vNN.ext
```

Ejemplos:

```text
20260803_Reunion_Coordinacion_Semanal_CEO_Transcript_Ejecutivo_v01.md
20260803_Reunion_Coordinacion_Semanal_CEO_Transcript_Ejecutivo_v01.docx
```

No sobrescribir versiones aprobadas sin incrementar versión.

# 19.00 DEFAULT QUESTIONNAIRE

1. ¿Cuál es el nombre correcto de la reunión?
2. ¿Cuál es la fecha correcta?
3. ¿Cuál es la hora aproximada?
4. ¿Cuántas personas participaron?
5. ¿Quiénes participaron?
6. ¿Quién fue el expositor principal?
7. ¿Quieres transcript literal, ejecutivo o ambos?
8. ¿Qué hago con garabatos y lenguaje informal?
9. ¿Conservo la conversación inicial no laboral?
10. Confirma nombres de personas.
11. Confirma bancos e instituciones.
12. Confirma nombres de proyectos.
13. Confirma organismos técnicos.
14. Confirma a qué proyecto pertenece cada hito.
15. ¿Anonimizo personas irrelevantes?
16. ¿Conservo cifras completas?
17. ¿Marco cifras dudosas como `[POR CONFIRMAR]`?
18. ¿Incluyo acuerdos, tareas, riesgos, bloqueos y pendientes?
19. ¿Cómo identifico a los interlocutores?
20. ¿Qué formato final necesitas?

# 20.00 EXECUTION PROMPT TEMPLATE

```text
TASK_ID=TRANSCRIPT_CONSOLIDATION_EXECUTIVE_RECONSTRUCTION

OBJETIVO
Revisar y reconciliar todos los transcripts adjuntos de una misma reunión. Generar primero un diagnóstico comparativo y preguntas críticas. Después de recibir respuestas, crear un transcript ejecutivo consolidado y anexos de gestión.

REGLAS
1. No inventar datos.
2. No corregir silenciosamente nombres, cifras o fechas.
3. Usar la fuente más completa como base y las demás como contraste.
4. Marcar toda incertidumbre con [POR CONFIRMAR].
5. Eliminar conversación informal y garabatos cuando no aporten contenido.
6. Mantener cifras íntegramente cuando el usuario lo solicite.
7. Separar transcript de análisis.
8. No convertir opiniones en acuerdos.
9. No atribuir tareas sin evidencia.
10. Informar brechas.

OUTPUTS
A. Diagnóstico comparativo.
B. Preguntas de cierre.
C. Transcript ejecutivo en Markdown.
D. Documento Word con transcript, acuerdos, tareas, fechas, riesgos, bloqueos y pendientes.
E. Control de calidad.

CRITERIO DE ACEPTACIÓN
El resultado debe ser fiel, trazable, estructurado, legible por humanos y procesable por IA.
```

# 21.00 AI-READABLE FINAL BLOCK

```text
---AI_START---
TASK_ID=TRANSCRIPT_CONSOLIDATION_EXECUTIVE_RECONSTRUCTION
FINAL_STATUS=PASS|PASS_WITH_GAPS|FAIL
MEETING_DATE=
MEETING_TITLE=
SOURCE_COUNT=
PRIMARY_SOURCE=
SECONDARY_SOURCE=
PARTICIPANTS=
MAIN_SPEAKER=
OUTPUT_MD=
OUTPUT_DOCX=
UNCONFIRMED_ITEM_COUNT=
DECISION_COUNT=
TASK_COUNT=
RISK_COUNT=
BLOCKER_COUNT=
QA_STATUS=
NEXT_ACTION=
---AI_END---
```

Usar solo cuando el usuario necesite copiar evidencia a otra IA o workflow.

# 22.00 GOVERNANCE

## 22.01 Versionado

Toda modificación debe registrar versión, fecha, cambio, razón, impacto y compatibilidad.

## 22.02 Mejora continua

Registrar nuevos errores, gates, reglas de reconciliación, mejoras de preguntas, formatos, automatizaciones e integraciones.

## 22.03 No regresión

Una nueva versión no debe perder trazabilidad, marcado de incertidumbre, separación fuente/análisis, control humano, QA ni entregables mínimos.

# 23.00 RISKS AND LIMITATIONS

## 23.01 Limitaciones

- Sin audio, no existe garantía literal.
- Dos transcripts pueden compartir el mismo error.
- La fuente más detallada puede amplificar errores.
- El contexto empresarial puede ser insuficiente.
- Una reconstrucción plausible puede ser incorrecta.

## 23.02 Controles

- preguntas de cierre;
- etiquetas de incertidumbre;
- preservación de fuentes;
- reconciliación;
- QA;
- aprobación humana.

# 24.00 RECOMMENDED IMPLEMENTATION LEVELS

## 24.01 Nivel 1 — Manual asistido

Carga, comparación, preguntas, consolidación y outputs.

## 24.02 Nivel 2 — Semiautomatizado

Parser de timestamps, alineación por similitud, extracción de entidades, matriz de discrepancias y preguntas automáticas.

## 24.03 Nivel 3 — Automatizado con audio

Diarización, alineación audio-texto, validación fonética, confidence score, reconstrucción auditada y exportación multiformato.

# 25.00 RECOMMENDATION

Implementar inicialmente como skill gobernado de Nivel 1 con estructura compatible con Nivel 2.

No automatizar decisiones de corrección de nombres, cifras o responsabilidades sin gate humano.

# 26.00 CHANGELOG

## v1.0.0 — 2026-08-04

- Creación inicial.
- Basado en un proceso real de consolidación de dos transcripts.
- Incluye diagnóstico, preguntas, transcript ejecutivo, anexos, QA, outputs y gobernanza.
