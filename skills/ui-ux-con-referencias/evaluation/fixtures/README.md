# Fixtures para evaluación

Proyectos mínimos incluidos en el repo, para que los casos
de `evaluation/casos.md` se puedan reproducir sin FitFlow
y sin depender de una URL externa.

## Qué hay aquí

- `mini-crm/` — un CRM mínimo: tabla de pagos, formulario
  de registro de pago, tokens en `styles.css`, datos en
  `data.json` y lugar existente para decisiones en
  `decisiones.md`.
- `mini-landing/` — una landing mínima de terrenos, con
  datos reales de ejemplo en `data.json`.
- `referencias-fijas.md` — referencias fijas por ID, con
  URL verificada, qué se puede tomar de cada una y qué no.

## Cómo usarlos

Copia la carpeta del fixture a un directorio de trabajo
o ábrela directamente. No necesitas instalar nada.

```bash
# Ver la tabla de pagos
python3 -m http.server 8000 --directory evaluation/fixtures/mini-crm
# Abre http://localhost:8000/index.html

# Ver la landing
python3 -m http.server 8001 --directory evaluation/fixtures/mini-landing
# Abre http://localhost:8001/index.html
```

Los datos son ficticios, salvo los precios de la landing,
que son los del ejemplo de Ciudad Central Mérida:
133 m² desde $678,300, $5,100 por m². No son precios
vigentes ni una cotización.

## Datos incluidos, a propósito

En `mini-crm/data.json` hay: un pago vencido, un nombre
muy largo, un miembro sin teléfono y montos y fechas
variados. Son los casos que la UI debe soportar, no solo
el caso feliz.
