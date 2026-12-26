# 🗺️ plan

Decidir **cómo** se hará y en qué orden. Solo se lee código y se escribe el plan.

Skill: `agent-skills:planning-and-task-breakdown`

## Qué hacer

1. Lee `01-context.md` y `02-spec.md`, ya aprobada.
2. Ordena por dependencias: qué hay que construir antes que qué. Lo más arriesgado, al principio.
3. Divide en tareas que funcionen por sí solas (una funcionalidad completa, no "toda la base de datos"), de unos 5 archivos como máximo.
4. Pon un punto de control cada 2 o 3 tareas.
5. Comprueba que **cada `CA` tiene al menos una tarea**.
6. El coordinador enseña el resumen y pide la aprobación. Al pedirla, recuerda que autoriza commits y push en la rama de la tarea, e indica el nombre de la rama.

## Ajustes a la skill

- Un solo archivo, `03-plan.md`, en lugar de `tasks/plan.md` y `tasks/todo.md`.
- No actives el modo plan de tu herramienta: basta con no modificar código.
- Los puntos de control son comprobaciones automáticas, no paradas para el usuario.
- Marca cada tarea como `en orden` o `paralela`. Es `paralela` solo si no comparte archivos ni datos con otra que pueda ir a la vez.
- Si el proyecto no tiene tests, proponlo como decisión: añadirlos en una tarea o comprobar los `CA` a mano en `test`.
- Si hay pasos delicados (permisos, pagos, borrados, migraciones, claves), descríbelos de forma explícita para que el usuario los apruebe aquí.

## Conclusiones: `03-plan.md`

```markdown
# 🗺️ plan · <tarea>
Estado: esperando aprobación
Rama: tipo/yyyymmdd_titulo

## Enfoque          (y alternativas descartadas)
## Tareas
### T1 · <título>
- [ ] Hecha
- Cubre: CA1
- Criterios: …
- Comprobación: <comando o prueba>
- Archivos: …
- Depende de: ninguna · en orden
### Punto de control: T1-T2
## Pasos delicados
## Riesgos
```

Resumen para el usuario:

```
T1 Botón y redirección a Google   CA1       en orden
T2 Crear usuario al volver        CA2, CA3  en orden, tras T1
T3 Mensajes de error              CA4       paralela, tras T2
```

## Si la spec falla

No la cambies: explica el problema y vuelve a `spec` con el usuario.
