# 📋 spec

Acordar con el usuario **qué** se hará. El cómo es de `plan`. Lo hace el coordinador.

Skill: `agent-skills:spec-driven-development`

## Qué hacer

1. **Pasa a la skill `01-context.md` completo.** No vuelvas a preguntar lo que ya está respondido ahí ni lo que puedas averiguar en el código. Parte de `Preguntas para spec`.
2. **Ejecuta solo su fase de especificar** (con la división previa si la tarea es grande): muestra lo que das por supuesto, pregunta lo que falta y escribe la spec.
   - Pocas preguntas, primero las que más cambian el resultado y siempre con una respuesta recomendada.
3. **Ajusta el resultado** al formato de abajo.
4. **Enséñale un resumen y pide su aprobación**, y termina el turno.

## Ajustes a la skill

- Los criterios de éxito se numeran `CA1`, `CA2`… y se pueden comprobar. Los números no cambian después: `plan`, `test` y `review` los usan.
- No repitas comandos, estructura ni estilo del proyecto: enlaza a `01-context.md` y añade solo lo que cambia.
- Si el proyecto ya tiene `SPEC.md`, describe solo el cambio y no toques el original.
- Si la tarea es grande y el usuario acepta dividirla, sigue con la primera parte y deja anotadas las demás.

## Conclusiones: `02-spec.md`

```markdown
# 📋 spec · <tarea>
Estado: esperando aprobación

## Objetivo                 (qué cambia y para quién)
## Comportamiento           (casos normales, límite y errores)
## Criterios de aceptación
- CA1: Si <situación>, entonces <resultado>
## Límites                  (hacer siempre / preguntar antes / no hacer nunca)
## Fuera de alcance
## Decisiones               (qué se decidió y por qué)
```

## Tareas pequeñas

Escribe `02-spec-plan.md` con una spec breve seguida del plan (ver `steps/plan.md`), y pide una sola aprobación para los dos. Esa aprobación autoriza también commits y push.

## Termina cuando

No quedan preguntas abiertas y el usuario lo ha aprobado. Cambia entonces el `Estado:` a `aprobado`.
