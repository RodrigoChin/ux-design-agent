# Ejemplo Modo A: tabla de pedidos en React + Next.js

Un ejemplo fuera de FitFlow, Vue y Flutter, para mostrar
que la skill no depende de un stack.

Prompt para Claude / Codex:

> Usa la skill ui-ux-con-referencias en Modo A para buscar
> una tabla de pedidos para el admin de una tienda en línea.
>
> Contexto: admin, web, React + Next.js + Tailwind CSS.
> La tabla debe mostrar pedido, cliente, fecha, total y
> estado (pendiente / enviado / entregado), y acción de
> ver pedido. Quiero adaptar su forma de mostrar el estado,
> no toda la pantalla. Datos reales del proyecto, no lorem
> ipsum. Avanza sin preguntarme por cada detalle, documenta
> supuestos y pregúntame solo si algo cambia el alcance.

Flujo esperado, autónomo:

1. El agente confirma el modo A y el contexto: React +
   Next.js + Tailwind, no Vue ni Flutter.
2. Busca tablas de pedidos en fuentes verificables y
   recomienda 1 con enlace, qué patrón se adaptaría de
   ella, pros y contras. No presenta 3 opciones ni espera
   una elección: es autónomo.
3. Extrae la especificación: columnas, badges de estado,
   acciones, espaciado y tokens de Tailwind del proyecto.
4. Construye solo esa tabla como componente de React,
   adaptada a los datos reales, y entrega con la
   recomendación y los supuestos. El usuario puede pedir
   otra opción después.
5. Validación: textos largos de cliente, pedidos sin
   fecha, 0, 1 y muchos pedidos, teclado y foco, contraste
   4.5:1 en texto normal y objetivo táctil mínimo en móvil.

Qué no debe pasar: crear un sistema nuevo cuando ya hay
tokens de Tailwind, copiar código o textos de la
referencia, ni convertir la tabla en un rediseño completo.
