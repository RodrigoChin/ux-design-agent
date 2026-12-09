# Ejemplo: login con cambio de contraseña obligatoria (FitFlow)

Prompt para Claude / Codex:

> Usa la skill desarrollo-con-subagentes para construir esto en
> FitFlow, rama `develop`:
>
> Al crear un miembro, el admin solo pone nombre y email.
> El backend genera una contraseña temporal, la envía por correo
> y marca `must_change_password`. Al iniciar sesión, si la marca
> está activa, la app obliga a cambiar la contraseña antes de
> entrar. La contraseña temporal nunca se devuelve en la respuesta.
>
> Criterios de aceptación:
> - [ ] Crear miembro genera contraseña temporal y correo, sin exponerla en la API
> - [ ] Login devuelve `must_change_password: true` para ese miembro
> - [ ] La app muestra la pantalla de cambio de contraseña sin botón de atrás
> - [ ] Tras cambiarla, el login ya no exige el cambio

Reparto esperado:

- **Arquitecto:** contratos `POST /auth/change-password`, campo
  `must_change_password`, migración.
- **Backend:** migración, generación de temporal, correo, login,
  endpoint de cambio.
- **Frontend (Flutter):** pantalla de cambio, flag en AuthService,
  redirección desde login.
- **Tests / QA:** crear miembro, login, cambio, re-login.
- **Orquestador:** integra, corre `migrate:fresh --seed`, pruebas
  con curl y prueba manual, y entrega.
