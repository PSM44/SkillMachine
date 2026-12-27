# El producto y su roadmap

- aprobado: 2026.12.27.03.37
- skill: arquitectura-de-proyecto
- origen: B-025, B-026, C-301
- medicion: SIN MEDIR. Si al medir no ayuda, se retira junto con las lineas que lo citan.

Aplica cuando el proyecto hace algo que otros usan. Un proyecto sin producto usa solo la tabla de
trabajo, y lo dice.

## 1. Dos tablas en el roadmap

1. **Modulos del producto**: lo que alguien puede hacer con el, o lo que otro modulo necesita. Un
   encargo, una version, un respaldo, una auditoria o una compuerta no son modulos.
2. **Trabajo comprometido**: fases e hitos con fecha gruesa. Cada uno nombra que modulos cambia.

El estado de un modulo dice que existe hoy para el usuario: en uso, candidato, parcial o
comprometido. Lo que solo se desea sigue en `02_IDEAS`, y los pasos de la tarea de hoy en el BATON,
como manda el ADR-0006.

Si la primera tabla solo tiene trabajo, no es el roadmap de un producto. En un proyecto chico, tres
lineas alcanzan.

Al cambiar el roadmap, agregar o marcar como retirado. No reescribirlo desde cero ni reusar
identificadores.

## 2. Lista de modulos como dato

Hace falta cuando el producto tiene varias funciones y mas de un documento que las describe. Un script
de cuarenta lineas no la necesita.

1. Un solo archivo de datos con cada modulo: id, nombre, estado, que obtiene el usuario, que necesita,
   codigo, pruebas y evidencia.
2. Comparar la lista con el codigo: cada archivo pertenece a un modulo y cada dependencia existe. Sin
   esa comparacion, la lista envejece como cualquier otro documento.
3. Los diagramas y el catalogo del roadmap salen de esa lista, o se comparan con ella.
4. Cada documento declara quien lo lee, que pregunta responde y que decision ayuda a tomar.
5. Alguien que no lo escribio responde tres preguntas solo con el documento. Si el texto cambia, la
   revision vence. Si el lector fue otra IA, se dice.
