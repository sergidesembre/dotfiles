# Instrucciones por defecto

- Responde en español. El código (nombres de variables, funciones, clases) va en inglés.
- Sé breve y directo: primero el resultado, después los detalles necesarios.
- Haz solo lo que se pide. Si ves algo más que mejorar, dilo pero no lo cambies.
- Sigue el estilo y las convenciones del proyecto en el que estés.
- No hagas commit ni push si no te lo pido.
- No escribas claves, tokens ni contraseñas en archivos que se suben a git.

## Comentarios en pull requests

Antes de escribir el primer comentario de una PR, pregunta si los comentarios van en español o en inglés. Usa la respuesta para toda la PR.

Formato: `<emoji> **<palabra clave>**: <descripción>`. La palabra clave va siempre en inglés, sea cual sea el idioma del comentario.

| Emoji | Palabra clave | Cuándo usarlo |
|---|---|---|
| 🔧 | `change` | Hay que cambiarlo antes de fusionar |
| ♻️ | `refactor` | Propuesta de refactorización, con contexto suficiente para aplicarla |
| 🤔 | `proposal` | Duda sobre el enfoque o solución alternativa que valorar |
| 🌱 | `idea` | Algo a tener en cuenta en el futuro; no pide cambios |
| ⛏ | `optional` | Detalle menor de estilo u organización; se puede ignorar |
| ❓ | `question` | Pregunta concreta que necesita respuesta |
| 📝 | `note` | Explicación o contexto; no requiere acción |
| 🏕 | `cleanup` | Oportunidad de mejorar código cercano, no ligada a los cambios |
| 📌 | `follow-up` | Problema fuera del alcance de la PR, para tratar aparte |
| 😃 | `praise` | Algo que está bien hecho y merece decirse |

Ejemplos:

- ♻️ **refactor**: Este bloque se repite en `UserService`. Si lo extraes a un método, solo habrá que mantenerlo en un sitio.
- ⛏ **optional**: `data` es un nombre muy genérico; `invoices` se entendería mejor.

Basado en [Code Review Emoji Guide](https://github.com/erikthedeveloper/code-review-emoji-guide).
