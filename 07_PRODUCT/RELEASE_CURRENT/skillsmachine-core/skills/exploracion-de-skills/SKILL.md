---
name: exploracion-de-skills
description: "Trae la lista de skills de SkillsMachine y el metodo para acordar con el humano cuales usar, exportarlas y comprobar que llegaron. Tambien se llama SKILLS_EXPLORATION. Usala en un chat sin acceso a las carpetas ni el paquete instalado, cuando el humano pregunte que skills hay, y cuando cambie el tipo de trabajo. No la uses para crear o archivar skills, que es mejora-de-skills."
license: Proprietary
metadata:
  aprobado: "PENDIENTE"
  estado: CANDIDATO
  dueno: Pablo San Martin
  origen: "idea de Pablo del 2026-12-27; el texto no esta aprobado"
  ultima_evaluacion: "PENDIENTE"
---
# Exploracion de skills

## Contrato

**Cuando aplica.** Un chat sin el paquete instalado y sin acceso a las carpetas. El humano pregunta que skills hay. Cambio el tipo de trabajo.

**Cuando no aplica.** Claude Code con el paquete instalado, donde la lista ya esta a la vista. Crear, cambiar o archivar una skill.

**Como.**
1. Preguntar que resultado se busca, si no esta claro.
2. Proponer de una a tres skills del catalogo de abajo, cada una con su razon. Nombrar tambien las que se pensaron y se descartaron. Iterar hasta que el humano acuerde el conjunto.
3. Preguntar en que carpeta dejarlas y entregar el comando completo de la seccion Exportar. No escribir un script nuevo.
4. El humano corre el comando y sube los archivos.
5. Demostrar la recepcion de cada skill: su nombre, su fecha de aprobacion o PENDIENTE, si llego la marca de fin, y que se va a hacer distinto en esta tarea por haberla leido.
6. Empezar el trabajo solo cuando la lista recibida coincide con la acordada.
7. Volver a revisar el conjunto cuando cambie el tipo de trabajo, cuando un bloqueo moleste, o cuando una skill que correspondia no se uso. Como respaldo, cada diez pedidos del humano. Ese numero lo propuso Pablo y lo puede cambiar.

**Cuando termina.** Cuando el conjunto esta acordado, cada skill acordada tiene su demostracion de recepcion, y no falta ninguna.

**Permitido.** Proponer, descartar y recomendar no usar ninguna. Pedir que se suba otra vez un archivo cortado.

**Prohibido.**
- Decir solo "recibido y entendido". En su lugar, la demostracion del paso 5.
- Aplicar de memoria una skill que no se subio. En su lugar, pedirla.
- Subir todas por las dudas. En su lugar, las que cambian algo en esta tarea.
- Inventar una skill que no esta en el catalogo. En su lugar, decir que falta.
- Suponer que los bloqueos automaticos rigen en un chat. En su lugar, avisar que ahi las prohibiciones dependen de leerlas.

**Por que.** En un chat sin acceso a las carpetas, la IA no puede saber que skills existen, y sin una demostracion nadie distingue haberlas leido de decir que se leyeron.

## Exportar

El humano lo corre en PowerShell, cambiando los nombres y la carpeta:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "C:\01. GitHub\Skills\07_PRODUCT\RELEASE_CURRENT\skillsmachine-core\scripts\Exportar-Skills.ps1" -Skills "nombre-uno,nombre-dos" -Carpeta "<carpeta que elija el humano>"
```

Crea ahi la carpeta `SKILLS_PARA_SUBIR`, con un archivo por skill que ya trae sus anexos. El archivo `_NO_SUBIR_registro.json` es del script. Si la ruta del paquete cambio, preguntarla.

## Catalogo

Es la descripcion de cada skill, copiada. `scripts/test/test_paquete.py` falla si una difiere.

- **arquitectura-de-proyecto**: Decide que carpetas y archivos deben existir en un proyecto, cuando materializar una nueva y como nombrar rutas e identificadores. Usala al crear o reparar la estructura de un repositorio, al decidir donde va un artefacto nuevo, y al promover o retirar una carpeta. No la uses para el contenido interno de los archivos ni para el inventario, que es inventario-del-proyecto.
- **continuidad-de-sesion**: Abre, continua y cierra sesiones de trabajo sin perder contexto entre una y otra. Usala al retomar un proyecto en frio, al terminar una sesion, y cuando haya que dejar o leer el estado para quien siga. No la uses para dar de alta un proyecto nuevo ni para reconstruir el historial de chats.
- **ejecucion-de-scripts**: Entrega y ejecuta scripts de forma controlada por el humano, con salida final parseable. Usala cuando la IA deba producir un ejecutable en PowerShell, Bash, Python o Node, cuando un script sea largo para pegar en la terminal, o cuando haya que devolver evidencia de una corrida. No la uses para comandos sueltos de lectura ni para decidir que modelo usar.
- **ejecucion-multifrente**: Coordina un trabajo de varias partes sin vision de tunel: mira el resultado completo, separa las dependencias reales y avanza en paralelo lo que se puede. Tambien se llama NTV (No Tunnel Vision). Usala cuando un encargo tenga tres o mas partes, cuando algo quede bloqueado y haya que decidir que sigue, y al cerrar un trabajo de varios frentes. No la uses para una tarea corta de un solo paso ni para decidir si un resultado esta probado, que es verificacion-y-entrega.
- **feedback-critico**: Revisa un documento, un plan, un prompt o una propuesta buscando fisuras, omisiones y riesgos, sin halagos ni relleno. Usala cuando se pida opinion o revision, antes de aprobar algo, y antes de escribir un prompt relevante. No la uses para depurar una falla tecnica ni para ejecutar el trabajo revisado.
- **forma-de-trabajo**: Fija como colaborar y comunicarse con el humano en este entorno: idioma, tono, cuando preguntar, como separar lo comprobado de lo supuesto y como reportar. Usala al empezar a trabajar con una IA que no conoce estas preferencias, al preparar un encargo o un reporte, y cuando el humano diga que la respuesta no le sirve asi. No la uses para revisar un documento, que es feedback-critico, ni para coordinar varios frentes, que es ejecucion-multifrente.
- **git-staging-explicito**: Prepara, confirma y publica cambios en git con stage explicito, archivo por archivo. Usala antes de cualquier git add, commit, push o merge, y cuando el worktree tenga cambios sin clasificar. No la uses para resolver conflictos de merge, reescribir historia, ni para operaciones de solo lectura como status, log o diff.
- **inicio-de-proyecto**: Da de alta un proyecto nuevo: define su primer resultado, sus limites de inversion y el conjunto minimo de skills y controles que va a usar. Usala cuando se crea un proyecto, cuando se inscribe uno existente en SkillsMachine, o cuando un proyecto no tiene HUMAN, BATON ni inventario. No la uses para retomar una sesion ya abierta ni para reparar la estructura de un repositorio existente.
- **intercambio-con-ia**: Prepara y entrega contexto y evidencia a una IA sin inundarla ni perder archivos. Usala cuando haya que subir contexto o resultados a un chat, cuando una entrega se deba partir en tandas, y cuando se use una carpeta temporal de intercambio. No la uses para decidir el contenido ni para publicar en el repositorio.
- **inventario-del-proyecto**: Describe el contenido real de un proyecto en disco de forma determinista y legible para humanos y para IA. Usala cuando haya que saber que hay en un repositorio, detectar deriva entre lo declarado y lo real, o preparar contexto antes de un cambio estructural. No la uses para interpretar negocio, sacar conclusiones ni decidir que se cambia.
- **mejora-de-skills**: Revisa, consolida y archiva las skills y controles que se estan usando, con datos de uso en vez de opinion. Usala al cerrar una sesion para anotar candidatos, cada cierta cantidad de sesiones para la revision completa, y cada vez que se cambia de modelo. No la uses para escribir una skill nueva desde cero sin haber revisado si ya existe una que la cubra.
- **problemas-e-incidentes**: Ataca un problema con metodo y registra lo aprendido, en vez de probar cambios al azar. Usala cuando algo falla, cuando un arreglo no funciona a la primera, y cuando el mismo error se repite. No la uses para feedback sobre un documento ni para decidir si una idea entra al alcance.
- **seguridad-y-secretos**: Mantiene el trabajo dentro del perimetro autorizado y las credenciales fuera del repositorio. Usala antes de escribir fuera del root, al manejar claves o datos sensibles, antes de cualquier borrado, y al verificar donde quedo realmente un archivo entregado. No la uses para permisos del sistema operativo ni para seguridad de un producto que se despliega.
- **seleccion-de-modelo**: Elige modelo, herramienta y modo de trabajo para una tarea, y controla el gasto. Usala al empezar una tarea que cuesta tokens o dinero, al evaluar una herramienta o un modelo local nuevo, y cuando convenga bajar de modelo. No la uses para ejecutar la tarea ni para decidir el alcance.
- **verificacion-y-entrega**: Comprueba con evidencia que un resultado funciona antes de declararlo listo, y que el archivo entregado es el que se probo. Usala antes de decir que algo pasa, al disenar una prueba o un control, y al entregar un archivo, paquete o version a otra persona. No la uses para buscar la causa de una falla, que es problemas-e-incidentes, ni para opinar sobre un documento, que es feedback-critico.

## Nota para Pablo

Subis solo este archivo para empezar. Sirve para el chat de claude.ai; en Claude Code con el paquete instalado no hace falta. Es tu idea de SKILLS_EXPLORATION con dos cambios: el script es siempre el mismo y ya esta probado, y la revision sale de lo que pasa en el trabajo, con tus diez pedidos como respaldo. El texto espera tu aprobacion.
