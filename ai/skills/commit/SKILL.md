---
name: commit
description: Crea un commit con el formato de la plantilla de git del usuario. Usar cuando pida hacer un commit o redactar un mensaje de commit.
---

# Commit

1. Revisa los cambios con `git status`, `git diff` y `git diff --staged`.
2. Si ya hay archivos en *staged*, incluye solo esos. Si no, añade por nombre los relacionados con la tarea (no uses `git add -A`).
3. Si hay cambios sin relación entre sí, propón separarlos en varios commits.
4. Escribe el mensaje con este formato:

   ```
   tipo(contexto)!: título

   Cuerpo opcional: qué cambia y por qué.

   Pie opcional: enlaces, referencias, quién pide la tarea.
   ```

   - Tipos: `feat`, `fix`, `docs`, `style`, `refactor`, `test`, `chore`, `perf`, `security`.
   - `(contexto)` es opcional: una palabra clave (`parse`, `api`, `lang`…).
   - `!` solo si es urgente o puede romper compatibilidad.
   - Título de menos de 50 caracteres; líneas del cuerpo de menos de 72.
   - Usa el idioma de los commits anteriores del repositorio (`git log`).
5. No hagas push si no se ha pedido.
