# 👀 review

Revisar el código de la rama con ojos nuevos. **No corrige nada.**

Skills:

- `agent-skills:code-review-and-quality`, siempre.
- `agent-skills:security-and-hardening`, si hay login, permisos, datos personales, entrada de usuarios o servicios externos.
- `agent-skills:performance-optimization`, si la spec pide rendimiento o hay un problema concreto a la vista.

## Qué hacer

1. Lee `02-spec.md`, `03-plan.md`, `06-test.md` y los cambios de la rama (`git diff <base>...HEAD`).
2. **Empieza por los tests**: con el código sin cambios pendientes, invierte una condición de las añadidas, ejecuta los tests y restaura el archivo. Si ninguno falla, falta un test. Al acabar, `git status --porcelain` debe estar igual que al empezar.
3. Revisa si el código es correcto, legible, encaja en el proyecto, es seguro y rinde bien. Comprueba que no falta ningún `CA` y que no hay nada fuera de alcance.
4. **Confirma cada problema** en el código que lo rodea antes de darlo por bueno. No encontrar nada es un resultado válido.
5. Ordénalos por gravedad, con `archivo:línea` y solución propuesta.

## Gravedad

| | En la skill | Siguiente paso |
|---|---|---|
| 🔴 Crítico | Critical | `fix` |
| 🟠 Necesario | Required | `fix` |
| 🟡 Opcional | Optional | el usuario decide en `ship` |
| ⚪ Detalle | Nit | el usuario decide en `ship` |

Lo que ya estaba antes de la tarea va aparte y no se corrige.

## Después de `fix`

Revisa solo lo corregido: que cada problema esté resuelto y no haya otro nuevo. Si `fix` dice que uno no procede, comprueba sus pruebas y decide. Si no estáis de acuerdo, decide el usuario.

## Tareas pequeñas

Solo con `code-review-and-quality`.

## Conclusiones: `07-review.md`

```markdown
# 👀 review · <tarea>
Estado: terminado
Commit revisado: <hash>

## Veredicto         (listo / hay que corregir)
## Problemas         (R1, R2… con gravedad, archivo:línea y solución)
## Ya estaba antes
## Tests             (condición invertida y qué pasó)
```
