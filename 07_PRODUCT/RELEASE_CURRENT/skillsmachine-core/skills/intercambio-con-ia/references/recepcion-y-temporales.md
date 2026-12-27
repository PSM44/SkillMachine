# Recepcion completa y dueno de los temporales

- aprobado: 2026.12.27.03.37
- skill: intercambio-con-ia
- origen: B-016, B-018
- medicion: SIN MEDIR. Si al medir no ayuda, se retira junto con las lineas que lo citan.

## 1. Recepcion de instrucciones largas

Aplica a encargos, especificaciones y contratos con secciones. No a mensajes cortos ni a datos.

Quien envia declara, tambien fuera del archivo: bytes y SHA-256, primera y ultima seccion,
cantidad de secciones y una marca de fin.

Quien recibe, antes de cambiar nada:
1. calcula tamano y hash y los compara;
2. lista las secciones y revisa que la numeracion no tenga huecos;
3. busca la marca de fin;
4. declara COMPLETA, INCOMPLETA o SIN_VERIFICAR, y que falta.

Un hash igual prueba que es el archivo enviado, no que quien lo envio lo haya escrito entero. Por
eso los pasos 2 y 3 van siempre. La primera pagina del resultado dice que falto y con que alcance
se trabajo.

## 2. Dueno de cada temporal

1. Cada corrida trabaja en su propia carpeta, o con un prefijo unico si la carpeta debe ser plana,
   y anota lo que crea: archivos, procesos, tareas programadas y ventanas.
2. Al terminar borra solo lo que esta en esa lista, y vuelve a comprobar su identidad antes.
3. No prueban propiedad: un nombre parecido, una fecha parecida, un hash igual ni estar en una
   carpeta temporal.
4. Si el dueno es dudoso, no se borra, mueve ni cierra. Se informa ruta, tamano, fecha y la duda.
5. Las pruebas que abren ventanas o toman el teclado no corren frente a quien usa el equipo.
