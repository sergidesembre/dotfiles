# 🧹 simplify

Dejar más claro el código nuevo **sin cambiar lo que hace**.

Skill: `agent-skills:code-simplification`

## Qué hacer

1. Lee `01-context.md`, `02-spec.md` y los cambios de la rama (`git diff <base>...HEAD`). No mires el resto del proyecto más que para entenderlos.
2. Entiende cada parte antes de tocarla: para qué sirve y quién la usa.
3. Busca código duplicado o muerto, funciones demasiado largas, anidamientos y nombres poco claros.
4. Simplifica de una en una y pasa los tests tras cada cambio. Si alguno falla, deshaz ese cambio.
5. Haz commits `refactor` separados, revisa la autoría y haz push.

## Reglas

- Si hay que modificar un test para que pase, el comportamiento ha cambiado: descarta la simplificación.
- No toques código que la tarea no haya modificado.
- Si el código ya está claro, no cambies nada y dilo.
- No se repite después de `fix`.

## Tareas pequeñas

Se salta si el cambio es corto y afecta a un solo archivo. Dilo al usuario.

## Conclusiones: `05-simplify.md`

```markdown
# 🧹 simplify · <tarea>
Estado: terminado

## Cambios      (antes → después, por qué y commit)
## Descartado   (y por qué)
## Tests        (resultado final)
```
