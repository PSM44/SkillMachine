# SkillsMachine Core

Nucleo transversal de PS.SkillsMachine: como se trabaja con la IA, por que, y que esta
permitido y que no. Se instala en cada proyecto como paquete, no se copia.

- aprobado: 2026.12.27.03.37
- contenido: 16 skills (cuatro candidatas), 8 decisiones, 48 casos de evaluacion y el catalogo de estructura
- indice: [INDICE.md](INDICE.md) | inventario de origen: [INVENTARIO.md](INVENTARIO.md) | propuestas incorporadas, sin medir: [PROPUESTAS.md](PROPUESTAS.md)

## Que resuelve

La IA llega a un proyecto sin saber como se trabaja ahi. Este paquete le da dos cosas al
mismo tiempo, y a Pablo le sirve de memoria de lo acordado:

1. **Skills**: un archivo por tema, con un contrato de seis campos que dice cuando aplica,
   cuando no, como se hace, cuando termina, que esta permitido, que esta prohibido y por que.
   Al final de cada una hay una nota corta dirigida al humano.
2. **Guardias**: las prohibiciones que se pueden comprobar sin criterio se revisan antes de
   ejecutar el comando. Rigen aunque ninguna skill se haya cargado.

## Que impide, sin depender de que la IA haya leido nada

| Id | Que bloquea |
| --- | --- |
| GIT-ADD-TODO | `git add -A` y `--all` |
| GIT-ADD-PUNTO | `git add .` |
| GIT-ADD-PATRON | `git add` con comodines |
| SALTO-VALIDACION | `--no-verify` |
| PUSH-FORZADO | `git push --force` y `-f`. `--force-with-lease` sigue permitido |
| BORRADO-RECURSIVO | `rm -rf` y equivalentes |
| DESINSTALACION | desinstalar software del sistema |
| SECRETO-EN-CLARO | exportar o escribir una clave en texto plano |
| GIT-CLEAN-FORZADO | `git clean -f`. `git clean -n` sigue permitido |
| DESCARGA-EJECUTADA | pasar una descarga directo a un interprete, como `curl ... \| bash` |
| SKILL-EXTERNA-DIRECTA | `npx skills add` y equivalentes |
| FUERA-DE-ROOT | escribir un archivo fuera del root del proyecto |
| RUTA-PROTEGIDA | escribir en `.git/config`, `.git/hooks`, `.ssh`, credenciales o `.env` |

Las reglas estan en un solo archivo, `scripts/reglas.json`. Agregar una es agregar una entrada
ahi y su caso en la prueba. No hay que tocar codigo.

## Como se instala en un proyecto

1. En el proyecto que va a consumirlo, agregar este marketplace:
   `/plugin marketplace add "C:\01. GitHub\Skills\07_PRODUCT\RELEASE_CURRENT"`
2. Instalar el paquete: `/plugin install skillsmachine-core@skillsmachine`
3. Reiniciar la sesion para que los hooks queden activos.
4. Comprobar con `/plugin` que aparece instalado, y con `/hooks` que estan los dos PreToolUse.

Para fijar la version, el proyecto declara el paquete con su numero en su propia configuracion.
El control de documentos de las skills es la fecha de aprobacion, no ese numero.

## Como se usa en un chat sin el paquete

Subir solo `skills/exploracion-de-skills/SKILL.md`. Trae la lista de skills y el metodo para acordar cuales
usar, exportarlas con `scripts/Exportar-Skills.ps1` y comprobar que llegaron. En un chat no rigen los
bloqueos automaticos.

## Como se comprueba que funciona

Desde la raiz del paquete:

- `python3 scripts/test/test_reglas.py` comprueba las reglas contra 63 comandos: 35 que deben
  bloquearse y 28 que deben pasar. El segundo grupo es el que importa: evita que una regla
  nueva bloquee trabajo legitimo.
- `python3 scripts/test/test_paquete.py` comprueba los manifiestos, el frontmatter de cada
  skill, que cada contrato tenga sus seis campos, que cada skill tenga casos de evaluacion y
  que las rutas citadas existan en el repositorio.
- `powershell.exe -NoProfile -File scripts/Build-Indice.ps1` regenera `INDICE.md` desde los encabezados.
- `claude plugin validate .` valida el manifiesto con el CLI oficial.

Las dos pruebas en Python existen porque corren en cualquier parte, tambien donde no hay
PowerShell. Los guardias si son PowerShell, porque es el shell del entorno de Pablo.

## Estructura

```
skillsmachine-core/
  .claude-plugin/plugin.json     manifiesto del paquete
  APROBACION.md                  fecha de aprobacion del paquete
  skills/<nombre>/SKILL.md       un archivo por tema
  hooks/hooks.json               engancha los dos guardias antes de ejecutar
  scripts/reglas.json            fuente unica de las reglas mecanicas
  scripts/Invoke-GuardiaComandos.ps1
  scripts/Invoke-GuardiaEscritura.ps1
  scripts/Build-Indice.ps1       genera INDICE.md por fecha de aprobacion
  scripts/Exportar-Skills.ps1    copia las skills elegidas para subirlas a un chat
  scripts/test/                  pruebas portables
  skills/arquitectura-de-proyecto/references/CATALOGO.md
                                 las 25 carpetas, los archivos minimos y que NO va en cada uno
  skills/<nombre>/references/    detalle que no cabe en el contrato
  decisiones/ADR-*.md            por que cada cosa es como es
  evals/CASOS.md                 cuando debe activarse cada skill
  INDICE.md                      generado, no editar
  INVENTARIO.md                  de donde viene cada skill
  PROPUESTAS.md                  las 45 propuestas: que entro, que no, y sin medir
```

## Que no hace

- No reemplaza la maquinaria actual de BUILD y casos de uso. Convive con ella hasta que
  pruebe que funciona.
- No muta otros proyectos por si solo.
- No autoriza nada: commit, push, BUILD, borrados y promocion a canon siguen necesitando
  autorizacion humana explicita.
