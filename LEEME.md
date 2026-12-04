# ESSENZA · Showroom web

## Qué hay en esta carpeta

- `index.html`: la web pública.
- `admin.html`: el panel de administración (tudominio.com/admin.html).
- `assets/`: imágenes, videos y `config.js` (la conexión con la base de datos).
- `supabase-setup.sql`: crea la base de datos del panel.

Se sube **toda la carpeta tal cual** al hosting.

## Conectar el panel (una sola vez, unos 15 minutos)

1. **Crear la base de datos.** Entrá a supabase.com, creá una cuenta y un proyecto nuevo (plan gratis, región São Paulo). Guardá la contraseña de la base que te pide.
2. **Crear las tablas.** En el proyecto: SQL Editor → New query → pegá todo el contenido de `supabase-setup.sql` → Run. Tiene que decir "Success".
3. **Crear los administradores.** Authentication → Users → Add user → Create new user. Poné el email y una contraseña para cada persona que va a usar el panel y marcá "Auto Confirm User".
4. **Cerrar el registro (importante).** Authentication → Sign In / Providers → desactivá "Allow new users to sign up" y guardá. Si queda activado, cualquiera podría crearse un usuario y entrar al panel.
5. **Conectar la web.** Project Settings → API (o el botón "Connect"): copiá la **Project URL** y la **anon public key** y pegalas en `assets/config.js`.
6. **Subir la carpeta** al hosting y entrar a `tudominio.com/admin.html` con uno de los usuarios del paso 3.

## Qué se maneja desde el panel

- **Unidades:** estado de cada una (disponible, reservada o vendida). La web lo muestra al instante en las plantas, el buscador y las fichas. Las vendidas no se pueden consultar.
- **Contacto:** el WhatsApp y el email de ventas a los que se manda la gente desde el formulario.
- **Consultas:** todo lo que se envía desde el formulario de la web queda guardado acá, con nombre, teléfono, email, unidad y mensaje. Se pueden marcar como atendidas o borrar.

## Para tener en cuenta

- La web no manda un mail automático cuando llega una consulta. Quedan en el panel, y además la persona tiene a mano los botones de WhatsApp y email. Si después quieren aviso por mail, se puede agregar.
- En el plan gratis, si el proyecto pasa una semana sin uso, Supabase lo pausa y hay que reactivarlo desde su web. Con visitas a la página no debería pasar.
- Si `assets/config.js` queda vacío, la web funciona igual con los datos escritos en `index.html` y el panel abre en modo demostración, sin guardar nada.
- Las superficies, ambientes y datos de cada unidad se cambian en `index.html` (bloque CONFIG, al principio del código).
