# Referencias fijas para evaluación

Usa estos IDs en los casos de `evaluation/casos.md`.
Son fijas para que dos ejecuciones se puedan comparar.
Si no hay acceso web, usa el fixture local y declara
que la referencia externa no pudo verificarse.

## REF-A — Tabla de shadcn/ui

- ID: REF-A
- URL verificada: https://shadcnstore.com/docs/components/table
- Qué es: tabla semántica con encabezado, cuerpo, pie y
  caption, para datos tabulares simples.
- Qué se puede tomar: estructura con `th` reales, caption
  accesible, estados hover y pie para totales.
- Qué no se puede tomar: código, marca ni textos de esa
  página. Solo estructura y patrones.

## REF-B — Tabla de shadcn UI Kit

- ID: REF-B
- URL verificada: https://shadcnuikit.com/components/table
- Qué es: variantes de tabla con filas, celdas y caption.
- Qué se puede tomar: variantes, espaciado y estados.
- Qué no se puede tomar: código, marca ni textos.

## REF-C — Referencia aprobada por el usuario

- ID: REF-C
- URL: la que el usuario pegue en el prompt del caso.
  En los casos reproducibles, si no se pega ninguna,
  REF-C no existe y el caso no la usa.
- Qué es: la web que el usuario ya aprobó.
- Qué se puede tomar: su estilo y layout, adaptados al
  proyecto. Nunca sus imágenes, logos, textos ni código.

## Regla

Una referencia sin URL verificada o sin ID fijo no cuenta
como referencia en una evaluación. Anótala como
“no verificada” y no la uses para comparar ejecuciones.
