# 🔍 context

Entender la tarea y el proyecto. **Sin proponer soluciones ni modificar código.**

## Qué hacer

1. **Lee la petición.** Si no se entiende qué se quiere conseguir, pregunta antes de seguir.
2. **Abre los enlaces**: los que dé el usuario y los que aparezcan dentro de ellos si afectan a la tarea. Un solo nivel.
   - GitHub con `gh`; Linear, Notion, Figma y similares con su conector; el resto, por web.
   - Si no puedes abrir uno, dilo y pide el contenido. No supongas lo que pone.
   - Anota el idioma de las fuentes: `ship` lo usa para escribir en la PR. Si hay varios, el de la fuente principal (la issue o el documento que define la tarea). Si no hay enlaces, el de la petición.
3. **Lee las reglas del proyecto**: `CLAUDE.md`, `AGENTS.md`, README y, si existen, `SPEC.md` y `CONSTRAINTS.md`.
4. **Localiza el código afectado**: cómo funciona hoy, qué depende de él y si ya existe algo parecido que reutilizar.
5. **Mira el historial**: commits recientes de esa zona y cambios sin guardar.
6. **Comprueba el punto de partida**: ejecuta tests, lint y compilación, y anota lo que ya falla.
7. **Estima el tamaño**:
   - *Pequeña*: 1 o 2 archivos, sin dudas importantes y sin nada delicado.
   - *Normal*: el resto.
   - *Grande*: varias funcionalidades que podrían entregarse por separado. Solo avisa; la división se decide en `spec`.

Párate solo si la petición no se entiende o el código contradice lo que pide. Las demás dudas pasan a `spec`.

## Conclusiones: `01-context.md`

Una página como máximo:

```markdown
# 🔍 context · <tarea>
Estado: terminado

## Petición           (literal, con sus enlaces)
## Conclusión         (2-3 frases)
## Cómo funciona hoy  (con archivo:línea)
## Reglas y comandos  (test, lint, compilación, arranque)
## Punto de partida   (qué pasa, qué falla ya, o si no hay tests)
## Fuentes            (cada enlace: qué aporta y si se pudo leer)
## Idioma de la PR     (el de las fuentes)
## Riesgos
## Preguntas para spec
## Tamaño             (y por qué)
```

## Termina cuando

Cada afirmación sobre el código cita un archivo, y lo que no se sabe aparece como pregunta.
