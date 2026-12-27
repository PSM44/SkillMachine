# ADR-0005 Un archivo por tema, con seccion para la IA y nota para el humano

- aprobado: 2026.12.26.20.03
- estado: VIGENTE

## Contexto
El repositorio tenia 39 skills y 14 controles para unos doce temas reales. Varios temas
estaban repartidos en cuatro archivos, y mantener dos documentos por tema, uno para la IA y
otro para el humano, significa actualizar y controlar dos.

## Decision
Un archivo por tema. El cuerpo es el contrato que lee la IA, con seis campos: cuando aplica,
cuando no, como, cuando termina, permitido y prohibido, por que. Al final, una seccion corta
dirigida a Pablo con lo que a el le sirve recordar. Los artefactos originales se quedan donde
estan y la skill los cita por ruta, para no perder el detalle.

## Alternativas descartadas
- Dos documentos por tema: duplica el mantenimiento, que es justo lo que se evita.
- Un documento largo y exhaustivo: la evidencia muestra que las skills exhaustivas rinden
  casi como no tener skill, mientras las compactas y las estandar son las que mas aportan.

## Consecuencia
Las skills quedan bajo 500 lineas. Lo que no cabe va a referencias, que se leen a demanda.
