#!/usr/bin/env python3
"""Valida el paquete sin necesitar PowerShell ni el CLI de Claude.
Comprueba manifiestos, frontmatter, secciones del contrato y que las rutas citadas existan.
aprobado: 2026.12.26.20.03"""
import json, pathlib, re, sys

RAIZ = pathlib.Path(__file__).resolve().parents[2]      # skillsmachine-core
def _raiz_repositorio(desde):
    """Sube hasta encontrar el root del repositorio, sin depender de la profundidad."""
    for d in [desde, *desde.parents]:
        if (d/".git").exists() or (d/"AGENTS.md").exists():
            return d
    return desde.parent.parent

ROOT = _raiz_repositorio(RAIZ)                           # root del repositorio
fallas, avisos = [], []

def chk(cond, msg):
    if not cond: fallas.append(msg)

# 1. Manifiestos
pj = RAIZ/".claude-plugin"/"plugin.json"
chk(pj.exists(), "falta .claude-plugin/plugin.json")
if pj.exists():
    d = json.loads(pj.read_text(encoding="utf-8"))
    chk("name" in d, "plugin.json sin name")
    chk(not re.match(r"(?i)^(claude|anthropic)", d.get("name","")), "nombre reservado en plugin.json")

ap = RAIZ/"APROBACION.md"
chk(ap.exists(), "falta APROBACION.md")
if ap.exists():
    chk(re.search(r"^aprobado: \d{4}\.\d{2}\.\d{2}\.\d{2}\.\d{2}\s*$", ap.read_text(encoding="utf-8"), re.M),
        "APROBACION.md sin aprobado yyyy.mm.dd.HH.mm")

mk = RAIZ.parent/".claude-plugin"/"marketplace.json"
chk(mk.exists(), "falta marketplace.json")
if mk.exists():
    m = json.loads(mk.read_text(encoding="utf-8"))
    for campo in ("name","owner","plugins"):
        chk(campo in m, f"marketplace.json sin {campo}")
    chk(isinstance(m.get("owner"),dict) and m["owner"].get("name"), "marketplace.json: owner sin name")
    for p in m.get("plugins",[]):
        chk("name" in p and "source" in p, "entrada de plugin sin name o source")
        src = (mk.parent.parent/p["source"]).resolve()
        chk(src.is_dir(), f"source inexistente: {p['source']}")

# 2. Hooks: el script que invocan debe existir
hk = RAIZ/"hooks"/"hooks.json"
chk(hk.exists(), "falta hooks/hooks.json")
if hk.exists():
    h = json.loads(hk.read_text(encoding="utf-8"))
    eventos = h.get("hooks",{})
    chk("PreToolUse" in eventos, "hooks.json sin PreToolUse")
    for grupo in eventos.get("PreToolUse",[]):
        chk(grupo.get("matcher"), "matcher vacio en PreToolUse")
        for hook in grupo.get("hooks",[]):
            args = hook.get("args",[]) or []
            for a in args:
                if "CLAUDE_PLUGIN_ROOT" in a and a.endswith(".ps1"):
                    rel = a.split("}",1)[1].lstrip("/\\")
                    chk((RAIZ/rel).exists(), f"hook apunta a script inexistente: {rel}")

# 3. reglas.json
rg = RAIZ/"scripts"/"reglas.json"
chk(rg.exists(), "falta scripts/reglas.json")
if rg.exists():
    r = json.loads(rg.read_text(encoding="utf-8"))
    chk(r.get("aprobado"), "reglas.json sin aprobado")
    ids = [x["id"] for x in r.get("comandos",[])]
    chk(len(ids)==len(set(ids)), "ids de regla duplicados")
    for x in r.get("comandos",[]):
        for campo in ("id","patron","razon","skill"):
            chk(campo in x, f"regla {x.get('id','?')} sin {campo}")
        try: re.compile(x["patron"])
        except re.error as e: fallas.append(f"regla {x['id']}: patron invalido ({e})")
        chk((RAIZ/"skills"/x["skill"]/"SKILL.md").exists(), f"regla {x['id']} cita skill inexistente: {x['skill']}")

# 4. Skills
SECCIONES = ["**Cuando aplica.**","**Cuando no aplica.**","**Como.**",
             "**Cuando termina.**","**Permitido.**","**Prohibido.**","**Por que.**"]
skills = sorted((RAIZ/"skills").rglob("SKILL.md"))
chk(len(skills)>0, "no hay skills")
for s in skills:
    txt = s.read_text(encoding="utf-8")
    lineas = txt.splitlines()
    chk(lineas[0]=="---", f"{s.parent.name}: no empieza con frontmatter")
    def campo(n):
        m = re.search(rf"^\s*{n}:\s*(.+?)\s*$", txt, re.M)
        return m.group(1).strip('"') if m else ""
    nombre, desc = campo("name"), campo("description")
    chk(nombre==s.parent.name, f"{s.parent.name}: name no coincide con la carpeta")
    chk(re.fullmatch(r"[a-z0-9]+(-[a-z0-9]+)*", nombre or "x_"), f"{s.parent.name}: name no es kebab-case")
    chk(0 < len(desc) <= 1024, f"{s.parent.name}: description fuera de rango")
    chk(len(nombre) <= 64, f"{s.parent.name}: name supera 64 caracteres")
    # una candidata puede no tener aprobacion todavia; una vigente no
    pendiente = campo("aprobado")=="PENDIENTE" and campo("estado")=="CANDIDATO"
    chk(pendiente or re.fullmatch(r"\d{4}\.\d{2}\.\d{2}\.\d{2}\.\d{2}", campo("aprobado")), f"{s.parent.name}: aprobado mal formado")
    chk(campo("estado") in ("VIGENTE","CANDIDATO","ARCHIVO"), f"{s.parent.name}: estado invalido")
    for sec in SECCIONES:
        chk(sec in txt, f"{s.parent.name}: falta la seccion {sec}")
    chk("## Nota para Pablo" in txt, f"{s.parent.name}: falta la nota para el humano")
    if len(lineas) > 500: fallas.append(f"{s.parent.name}: supera 500 lineas ({len(lineas)})")
    # rutas citadas en fuentes
    for ruta in [x.strip() for x in campo("fuentes").split(";") if x.strip()]:
        if not (ROOT/ruta).exists(): avisos.append(f"{s.parent.name}: fuente no encontrada -> {ruta}")
    for ruta in [x.strip() for x in campo("controles").split(";") if x.strip()]:
        if not (ROOT/ruta).exists(): avisos.append(f"{s.parent.name}: control no encontrado -> {ruta}")

# El catalogo de exploracion-de-skills repite cada descripcion: debe ser identica
def descripcion(p):
    m = re.search(r'^description: "(.*)"\s*$', p.read_text(encoding="utf-8"), re.M)
    return m.group(1) if m else ""
EXPLORACION = "exploracion-de-skills"
if (RAIZ/"skills"/EXPLORACION/"SKILL.md").exists():
    t = (RAIZ/"skills"/EXPLORACION/"SKILL.md").read_text(encoding="utf-8")
    listadas = dict(re.findall(r"^- \*\*([a-z0-9-]+)\*\*: (.+?)\s*$", t.split("## Catalogo",1)[-1], re.M))
    reales = {s.parent.name: descripcion(s) for s in skills if s.parent.name!=EXPLORACION}
    for n in sorted(set(listadas)|set(reales)):
        chk(listadas.get(n)==reales.get(n), f"{EXPLORACION}: el catalogo no coincide con {n}")

# 5. Casos de evaluacion: uno por skill
casos = (RAIZ/"evals"/"CASOS.md")
chk(casos.exists(), "falta evals/CASOS.md")
if casos.exists():
    c = casos.read_text(encoding="utf-8")
    for s in skills:
        chk(f"## {s.parent.name}" in c, f"evals: sin casos para {s.parent.name}")

print("\n"*5 + "=== BLOQUE FINAL ===")
print(f"estado: {'OK' if not fallas else 'FALLA'}")
print(f"skills: {len(skills)}")
print(f"fallas: {len(fallas)}")
print(f"avisos: {len(avisos)}")
for f in fallas: print(f"  FALLA  {f}")
for a in avisos: print(f"  AVISO  {a}")
print("siguiente: " + ("corregir las fallas" if fallas else "revisar avisos y validar en Windows"))
print("=== FIN ===")
sys.exit(1 if fallas else 0)
