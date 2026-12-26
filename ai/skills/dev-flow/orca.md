# dev-flow con Orca

Solo para el coordinador.

## Preparación

1. Usa la skill `orchestration` de Orca. Carga su guía actualizada como ella indica (`orca skills get orchestration`) y toma de ahí los comandos exactos: cambian entre versiones. Lo de abajo dice qué hacer, no con qué opciones.
2. Si la skill no está o la orquestación no responde, dilo y pregunta si sigue en una sola sesión. Es experimental y se activa en *Settings → Experimental*.
3. Crea **un Run por tarea**, con la petición del usuario como objetivo.

## Lanzar un paso

Cada paso con agente propio es una Task de ese Run. Créala cuando le toque, porque los siguientes pasos dependen de su resultado.

- **Título**: la cabecera del paso, por ejemplo `🧪 test · login_google`.
- **Worktree**: el actual (`current`). `.dev-flow/` no está en git y no aparece en otros worktrees.
- **Agente**: `claude`, salvo que el usuario pida otro. Cada paso, un agente nuevo; no reutilices el de un paso anterior.
- **Spec de la Task**:

  ```
  Eres el agente del paso `<paso>` de la skill dev-flow.
  Lee <ruta de la skill>/SKILL.md y <ruta de la skill>/steps/<paso>.md y haz solo ese paso.
  Carpeta de la tarea: <ruta absoluta>/.dev-flow/<tarea>/
  Rama principal: <base>. Ronda: <N>.
  Al terminar, escribe tu archivo de conclusiones y envía worker_done con el resumen.
  Si necesitas una decisión del usuario, usa `ask`.
  ```

Después de lanzarlo, termina tu turno: Orca te avisa cuando el agente acaba, pregunta o se para.

## Recoger el resultado

- El resumen del `worker_done` es el del propio paso. Enséñaselo al usuario con su cabecera y sigue con el paso que toque.
- `--outcome failed` significa que el agente no pudo hacer el paso. Si `test` o `review` encuentran problemas, el resultado es `succeeded` y los problemas van en el resumen.
- Las preguntas de un agente (`ask`) se las trasladas al usuario, con `⏸️ te espera`. No decidas por el usuario alcance, permisos ni nada delicado.
- Las aprobaciones de `spec`, `plan` y `ship` se piden siempre en tu conversación con el usuario.
- Si un agente se cae, mira qué dejó hecho (archivo de conclusiones, commits) antes de relanzarlo.

## Más adelante: pasos en paralelo

Todavía no se usa. Cuando se active:

- Solo las tareas del plan marcadas como `paralela`, cada una en su propio worktree.
- El coordinador incluye en la spec de la Task el contenido que necesite de `.dev-flow/`, porque en ese worktree no estará.
- `test` y `review` solo pueden ir a la vez en worktrees distintos: `review` cambia código un momento para probar los tests.
