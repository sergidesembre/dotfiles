# 🩹 fix

Corregir lo que han encontrado `test` y `review`, y nada más.

Skills: `agent-skills:debugging-and-error-recovery` para los fallos y `agent-skills:test-driven-development` para los tests que falten.

## Qué entra

- De `06-test.md`: los ❌.
- De `07-review.md`: los 🔴 y 🟠.
- Los opcionales que el usuario haya elegido en `ship`.

## Por cada problema, del más grave al menos grave

1. Reprodúcelo, si es un fallo.
2. Busca la causa, no el síntoma.
3. Escribe un test que falle por ese motivo, si se puede probar así.
4. Corrígelo con el cambio más pequeño posible y pasa todos los tests, el lint y la compilación.
5. Haz un commit por problema, revisa la autoría y haz push.

Si crees que un problema no procede, no lo ignores: explícalo con pruebas y `review` decidirá.

## Para y pregunta si

- la solución obliga a cambiar la spec;
- es delicada: permisos, pagos, borrados, migraciones o claves;
- no consigues reproducirlo o arreglarlo.

## Rondas

Después de cada ronda: `test` entero y luego `review` solo de lo corregido.

Máximo 2 rondas por tarea. Si tras la segunda queda algo, el coordinador para, cuenta qué se ha probado y propone opciones. Las correcciones de opcionales elegidas por el usuario no cuentan.

Cabecera: `🩹 fix · ronda 1/2 · <tarea>`

## Conclusiones: `08-fix.md`

```markdown
# 🩹 fix · <tarea>
Estado: terminado

## Ronda 1
| Problema | Resultado | Causa | Test | Commit |
|---|---|---|---|---|
### No procede       (con pruebas)
### Fuera de alcance
```

Resultado: ✅ corregido, 💬 no procede o ❌ sin resolver.
