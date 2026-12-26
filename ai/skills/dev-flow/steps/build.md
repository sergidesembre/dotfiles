# 🔨 build

Escribir el código, tarea a tarea.

Skills: `agent-skills:incremental-implementation` y `agent-skills:test-driven-development`. Si algo falla y la causa no es evidente, `agent-skills:debugging-and-error-recovery`.

## Preparación

1. **Cambios sin guardar**: si `git status --porcelain` muestra cambios que no son de esta tarea, para y pregunta.
2. **Rama**: créala con el nombre del plan (`git switch -c <rama>`), también si Orca abrió el worktree con otra rama. Si la rama actual tiene commits propios que no están en la principal, pregunta antes. Si la rama de la tarea ya existe, continúa en ella.
3. **Autorización de 1Password**: haz una firma y una conexión de prueba ahora, mientras el usuario está delante. No modifican nada:

   ```bash
   # solo si `git config commit.gpgsign` es true
   git commit-tree -S 'HEAD^{tree}' -m "prueba de firma"
   # solo si hay remoto
   git ls-remote --heads origin
   ```

   Si alguna falla o se queda esperando, avisa: 1Password tiene que estar abierto y desbloqueado. No desactives la firma.

## Por cada tarea del plan

1. Escribe un test que falle por el motivo correcto.
2. Escribe el código mínimo para que pase.
3. Ejecuta todos los tests, el lint y la compilación.
4. Haz el commit, con la skill `commit`. Un commit por tarea como mínimo.
5. Marca la tarea como hecha en `03-plan.md`.
6. Revisa la autoría y haz push (ver `SKILL.md`).

Los cambios sin comportamiento (configuración, documentación) no necesitan test. En los puntos de control, repite las comprobaciones y avisa solo si algo falla.

Cabecera durante el paso: `🔨 build 2/3 · <título de la tarea> · <tarea>`

## Para y pregunta si

- no consigues que un test pase o que compile;
- hace falta una decisión que no está en la spec;
- aparece algo delicado que el plan no describe.

Nunca borres, saltes ni debilites un test para que pase.

## Conclusiones: `04-build.md`

```markdown
# 🔨 build · <tarea>
Estado: terminado
Rama: …

## Hecho             (tarea → commit)
## Tests añadidos
## Decisiones        (y diferencias con el plan)
## Fuera de alcance  (visto y no tocado)
```
