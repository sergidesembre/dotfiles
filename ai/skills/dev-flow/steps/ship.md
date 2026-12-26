# 🚀 ship

Cerrar la tarea y crear la PR. Lo hace el coordinador. **Nunca hace merge.**

Skill: `agent-skills:documentation-and-adrs`, solo si hay documentación que actualizar.

## Qué hacer

1. **Comprueba que todo está listo**: sin ❌, 🔴 ni 🟠 pendientes, tests en verde en el último commit y nada sin commit. Si falta algo, vuelve al paso que toque.
2. **Actualiza la documentación** que el cambio deje anticuada (README, changelog…) en un commit `docs`. Si no hay, sigue.
3. **Enseña el resumen final y espera la decisión del usuario**:

   ```
   🚀 ship · login_google · ⏸️ te espera
   Criterios   3 ✅ · 1 ⚠️ CA4 sin comprobar (necesita cuenta real)
   Revisión    0 graves · 2 opcionales · 1 detalle
   Cambios     8 archivos · 6 commits · 1 ronda de fix

   ¿Creo la PR, corrijo antes algún opcional o lo dejo aquí?
   ```

   Enumera debajo los opcionales y detalles, para que pueda elegir. Si elige alguno: `fix`, `test`, `review` y vuelta aquí.
4. **Revisa la autoría** de todos los commits (ver `SKILL.md`) y haz push.
5. **Crea la PR** con `gh pr create`, en la sesión de `gh` del usuario. Si no hay sesión, pídele que ejecute `gh auth login`. Si el remoto no es GitHub, haz solo el push y dilo.
6. **Mira el CI**, si lo hay (`gh pr checks`). Si falla, explica por qué y propón pasar a `fix`; no lo hagas sin preguntar.

## La PR

- **Idioma**: título, descripción y cualquier comentario que escribas en la PR van en el `Idioma de la PR` de `01-context.md`, aunque con el usuario hables en otro. Traduce también los títulos de la descripción de abajo; los de la plantilla del proyecto se dejan como están.
- **Comentarios**: con el formato de `Comentarios en pull requests` de las instrucciones por defecto del usuario. No preguntes el idioma, aunque ahí lo pida: ya lo ha fijado `context`.
- **Título**: con el formato de la skill `commit`, por ejemplo `feat(auth): login con Google`.
- **Descripción**: la plantilla del proyecto, si existe. Si no:

  ```markdown
  ## Qué cambia y por qué
  ## Criterios comprobados
  ## Cómo probarlo
  ## Pendiente
  ```

- Los ⚠️ se dicen en la descripción; no se ocultan.
- Sin mención a ninguna IA ni enlaces a `.dev-flow/`, que no está en git.

## Conclusiones: `09-ship.md`

```markdown
# 🚀 ship · <tarea>
Estado: terminado
PR: <enlace, o por qué no hay>

## Resumen
## Pendiente
```

No borres `.dev-flow/<tarea>/` ni el worktree.
