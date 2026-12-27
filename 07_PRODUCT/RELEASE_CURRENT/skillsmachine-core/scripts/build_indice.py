#!/usr/bin/env python3
"""Puerto portable de Build-Indice.ps1. Misma salida. Para correr donde no hay PowerShell.
aprobado: 2026.12.26.20.03"""
import pathlib, re, sys

RAIZ = pathlib.Path(__file__).resolve().parent.parent

def campo(lineas, nombre):
    pat = re.compile(r"^\s*" + re.escape(nombre) + r"\s*:\s*(.+?)\s*$")
    for l in lineas:
        m = pat.match(l)
        if m:
            return m.group(1).strip('"').strip("'")
    return ""

filas = []
for arch in sorted((RAIZ/"skills").rglob("SKILL.md")):
    lineas = arch.read_text(encoding="utf-8").splitlines()
    filas.append(dict(nombre=campo(lineas,"name"), aprobado=campo(lineas,"aprobado"),
                      estado=campo(lineas,"estado"), evaluacion=campo(lineas,"ultima_evaluacion"),
                      descripcion=campo(lineas,"description"),
                      ruta=f"skills/{arch.parent.name}/SKILL.md", lineas=len(lineas)))

decisiones = []
for arch in sorted((RAIZ/"decisiones").glob("ADR-*.md")):
    lineas = arch.read_text(encoding="utf-8").splitlines()
    titulo = next((l[2:] for l in lineas if l.startswith("# ")), arch.stem)
    decisiones.append(dict(titulo=titulo, aprobado=campo(lineas,"- aprobado"),
                           ruta=f"decisiones/{arch.name}"))

o = ["# Indice del nucleo transversal", "",
     "Generado por scripts/Build-Indice.ps1. No editar a mano.",
     "El control de documentos es la fecha y hora de aprobacion, formato yyyy.mm.dd.HH.mm.", "",
     f"Skills: {len(filas)}. Decisiones: {len(decisiones)}.", "",
     "## Skills", "", "| Skill | Aprobado | Estado | Evaluacion | Lineas |", "| --- | --- | --- | --- | --- |"]
for f in sorted(filas, key=lambda x: (x["aprobado"], x["nombre"])):
    o.append(f"| [{f['nombre']}]({f['ruta']}) | {f['aprobado']} | {f['estado']} | {f['evaluacion']} | {f['lineas']} |")
o += ["", "## Decisiones", "", "| Decision | Aprobado |", "| --- | --- |"]
for d in decisiones:
    o.append(f"| [{d['titulo']}]({d['ruta']}) | {d['aprobado']} |")
o += ["", "## Cuando aplica cada skill", ""]
for f in sorted(filas, key=lambda x: x["nombre"]):
    o.append(f"- **{f['nombre']}**: {f['descripcion']}")
o.append("")

(RAIZ/"INDICE.md").write_text("\n".join(o)+"\n", encoding="utf-8")
print("\n"*6 + "=== BLOQUE FINAL ===")
print("estado: OK")
print(f"skills: {len(filas)}")
print(f"decisiones: {len(decisiones)}")
print(f"destino: {RAIZ/'INDICE.md'}")
print("siguiente: revisar INDICE.md y preparar la ruta en git")
print("=== FIN ===")
