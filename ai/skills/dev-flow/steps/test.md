# 🧪 test

Comprobar, sin haber escrito el código, que la aplicación hace lo que pide la spec. **No corrige nada.**

Skill: `agent-skills:browser-testing-with-devtools`, solo si el proyecto se ve en un navegador. Necesita el MCP `chrome-devtools` con perfil temporal; nunca lo conectes al Chrome del usuario. Si no está disponible, marca ⚠️ lo que no puedas comprobar.

## Qué hacer

1. Lee `02-spec.md` y los comandos y el punto de partida de `01-context.md`. **No leas `04-build.md` ni `05-simplify.md`**: no te dejes llevar por lo que dice quien programó.
2. Ejecuta todos los tests, el lint y la compilación. Compáralos con el punto de partida para separar lo que se ha roto ahora de lo que ya fallaba.
3. Arranca la aplicación y prueba cada `CA` como lo haría un usuario, con los errores y casos límite de la spec.
4. Guarda una prueba de cada resultado: salida del comando, respuesta de la API o captura, en `.dev-flow/<tarea>/evidence/`. Sin claves ni datos personales.
5. Comprueba que cada `CA` tiene un test automático o una explicación de por qué no.
6. Para lo que hayas arrancado y deja el código como estaba.

Usa datos de prueba. No actúes sobre producción ni sobre cuentas reales.

## Resultados

| | Significa | Siguiente paso |
|---|---|---|
| ✅ | Comprobado | `review` |
| ❌ | Falla, o el `CA` no tiene test ni explicación | `fix` |
| ⚠️ | No se ha podido comprobar, con el motivo | sigue, y se recuerda en `ship` |

Un test, lint o compilación que se ha roto ahora también es ❌.

## Tareas pequeñas

Solo los puntos 1, 2, 3 y 6.

## Conclusiones: `06-test.md`

```markdown
# 🧪 test · <tarea>
Estado: terminado
Commit probado: <hash>

## Resultado
| CA | Resultado | Prueba | Test automático |
|---|---|---|---|
## Tests, lint y compilación  (comparados con el punto de partida)
## Problemas                  (pasos para reproducir, esperado y obtenido)
## Sin comprobar              (y qué haría falta)
```

El resumen para el usuario es la lista de `CA` con su resultado.
