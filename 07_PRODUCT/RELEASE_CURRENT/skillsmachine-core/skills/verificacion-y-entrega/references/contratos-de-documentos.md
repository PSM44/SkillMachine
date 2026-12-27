# Contratos de documentos

- aprobado: 2026.12.27.03.37
- skill: verificacion-y-entrega
- origen: B-023, C-302
- medicion: SIN MEDIR. Si al medir no ayuda, se retira junto con las lineas que lo citan.

Aplica cuando varias reglas gobiernan documentos de los que otros dependen. No aplica a un README ni
a notas.

1. Una entrada por requisito: id, tipo de documento, nivel (obligatorio, recomendado, prohibido), la
   clausula exacta que lo exige con su version, y como se comprueba.
2. Un requisito sin clausula es del proyecto o del encargo, y se marca asi con su autoridad.
3. Una skill candidata solo recomienda.
4. Si cambia la regla de origen, el contrato queda vencido hasta que alguien lo lea.
5. Un programa puede comprobar presencia, forma, referencias y acuerdo entre documentos. El
   significado lo comprueba un lector, con nombre, fecha y hash del texto que leyo.
6. Un titulo o una palabra presente no prueba que haya contenido.
7. Al reemplazar un documento, comparar por significado y demostrar que no se perdio nada util.
8. Se reparan solo los documentos vigentes. Los historicos se listan con sus fallas.
9. Una excepcion lleva motivo, autoridad y fecha de revision. Sin autoridad, no vale.
