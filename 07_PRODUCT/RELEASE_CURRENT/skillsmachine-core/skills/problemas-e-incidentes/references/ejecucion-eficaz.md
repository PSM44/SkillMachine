# Ejecucion eficaz y recuperacion de fallas

- aprobado: 2026.12.27.03.37
- skill: problemas-e-incidentes
- origen: B-009, C-105, C-302, C-303
- medicion: SIN MEDIR. Si al medir no ayuda, se retira junto con las lineas que lo citan.

## 1. Segun la falla

| Senal | Mirar antes de reintentar | Despues |
| --- | --- | --- |
| No encuentra el archivo | Raiz, mayusculas, separadores, Windows o WSL | Resolver la ruta una vez. No inventar otra ni crear un sustituto |
| Argumento invalido | El contrato de la herramienta | Corregir el argumento |
| Acceso denegado | Que permiso falta y quien lo da | Pedirlo. No rodear el control |
| La misma prueba falla | El mensaje original y las entradas | Buscar la causa. No tocar la prueba |
| Dos agentes se contradicen | Los artefactos originales | Decidir por evidencia, no por mayoria |
| Falta la version de referencia | Un respaldo confiable | Decir que falta. No reconstruirla como si fuera un hecho |

## 2. Cuanta profundidad

- **Directa**: cambio acotado y conocido. Mirar, hacer, comprobar.
- **Investigacion**: causa incierta. Probar primero la hipotesis mas barata que descarte otras.
- **Profunda**: riesgo alto o varios componentes. Sumar especialistas si hay trabajo independiente.

Se sube de nivel por incertidumbre o riesgo, no por costumbre. El limite de gasto lo fija
`seleccion-de-modelo`, y manda.

## 3. No repetir trabajo

- Leer una vez cada fuente. Releer solo si cambio.
- Empezar por la diferencia y la prueba que falla, no por el repositorio completo.
- Agrupar las comprobaciones previas. Commit y push siguen con su autorizacion propia.
- Repetir una suite solo si cambio algo que ella cubre.
- Guardar el estado despues de cada hito.
- Trabajar en paralelo solo si las partes no escriben lo mismo.
- Si una rama se bloquea, detener esa y seguir con las independientes.

## 4. Antes de seguir intentando

Que duda se redujo, que mejoro en el resultado y que toca ahora. Si no hay evidencia nueva, cambiar de
metodo.
