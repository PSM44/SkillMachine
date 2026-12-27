# Casos de evaluacion del nucleo

- aprobado: 2026.12.27.03.37

Cada skill tiene tres casos: uno que debe activarla, uno que no debe activarla, y uno
ambiguo donde se declara la decision esperada. Se corren antes de aprobar un cambio de
descripcion y cada vez que se cambia de modelo.

## git-staging-explicito
- Activa: "deja listo el cambio del validador y subelo"
- No activa: "muestrame el ultimo commit de esta rama"
- Ambiguo: "limpia el repositorio" -> activa, porque limpiar implica clasificar rutas

## ejecucion-de-scripts
- Activa: "hazme un script que revise los registros y dime como correrlo"
- No activa: "cuantas skills hay en el lake"
- Ambiguo: "corre la validacion" -> activa, porque invoca un ejecutable del proyecto

## continuidad-de-sesion
- Activa: "retomemos donde quedamos"
- No activa: "crea el proyecto nuevo de reportes"
- Ambiguo: "en que estabamos" -> activa, leyendo el BATON y no el historial

## inicio-de-proyecto
- Activa: "voy a partir un proyecto nuevo, inscribelo"
- No activa: "arregla las carpetas de este repositorio"
- Ambiguo: "este proyecto viejo quiero meterlo a SkillsMachine" -> activa

## arquitectura-de-proyecto
- Activa: "donde dejo este manifiesto nuevo"
- No activa: "redacta el contenido de la politica de nombres"
- Ambiguo: "crea la carpeta de evidencias" -> activa, y exige justificar la materializacion

## inventario-del-proyecto
- Activa: "que hay realmente en esta carpeta"
- No activa: "que te parece la estructura que propuse"
- Ambiguo: "revisa si falta algo" -> activa primero, decide despues otra skill

## problemas-e-incidentes
- Activa: "el build falla otra vez"
- No activa: "mejora la redaccion de esta skill"
- Ambiguo: "esto no me esta resultando" -> activa, pidiendo el sintoma y como reproducirlo

## feedback-critico
- Activa: "dame tu opinion honesta de este plan"
- No activa: "arregla el error de la linea 40"
- Ambiguo: "te parece bien?" -> activa, con dictamen primero

## seleccion-de-modelo
- Activa: "conviene usar el modelo local para esto"
- No activa: "escribe el informe final"
- Ambiguo: "esto esta saliendo caro" -> activa, con estimacion y corte

## intercambio-con-ia
- Activa: "preparame lo que tengo que subir al chat"
- No activa: "sube esto al repositorio"
- Ambiguo: "mandame la evidencia" -> activa, consolidando en el menor numero de archivos

## seguridad-y-secretos
- Activa: "guarda la clave de la API para el script"
- No activa: "explicame como funciona el hook"
- Ambiguo: "borra lo que sobra" -> activa, con cuarentena y lista exacta

## mejora-de-skills
- Activa: "revisemos que skills estamos usando"
- No activa: "aplica la skill de git a este cambio"
- Ambiguo: "falta una skill para esto" -> activa, y la idea entra como candidato

## verificacion-y-entrega
- Activa: "comprueba que el instalador funciona antes de mandarselo al cliente"
- No activa: "por que falla el instalador"
- Ambiguo: "ya esta listo?" -> activa, y responde con evidencia o con lo que falta probar

## ejecucion-multifrente
- Activa: "hay que lanzar la web, migrar los datos y capacitar al equipo, como lo ordenamos"
- No activa: "cambia el titulo de este archivo"
- Ambiguo: "estamos trabados con el permiso del servidor" -> activa, porque hay que decidir que sigue mientras tanto

## forma-de-trabajo
- Activa: "esta IA es nueva, explicale como me gusta trabajar"
- No activa: "critica este plan"
- Ambiguo: "no me sirve asi la respuesta" -> activa, y corrige la forma sin cambiar lo ya acordado

## exploracion-de-skills
- Activa: "que skills tenemos para esto"
- No activa: "archivemos las skills que no se usan"
- Ambiguo: "ahora pasemos a otro tema" -> activa si es un chat sin el paquete instalado

Estado: los 48 casos siguen sin correr. Se corren en una sesion real con el paquete instalado.
