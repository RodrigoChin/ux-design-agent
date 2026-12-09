# Ejemplo: dashboard del CRM de FitFlow

Prompt para Claude / Codex:

> Usa la skill ui-ux-con-referencias, en modo guiado, para
> rediseñar el dashboard del CRM de FitFlow.
>
> Contexto: admin de gym, web responsive, Vue 3.
> Debe mostrar ingresos del mes, miembros activos,
> asistencia de hoy, renovaciones próximas y pagos recientes.
> Datos reales del proyecto, no lorem ipsum.
> Busca en Dribbble, Behance y Mobbin.

Flujo esperado, guiado:

1. El agente busca dashboards de admin / gym / SaaS en
   esos sitios y presenta 3 opciones con enlace, estilo,
   layout, pros y contras, y espera la elección antes
   de construir. Es guiado, por eso hay punto de elección.
2. El usuario elige 1, por ejemplo: "la 2, pero con sidebar
   claro como la 1".
3. El agente extrae tokens: colores, tipografía, layout,
   cards, tablas y estados.
4. Construye el dashboard en Vue siguiendo esos tokens.
5. Entrega con la referencia elegida, los tokens usados
   y cómo verlo.
