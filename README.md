# gh-centinela

Extensión de `gh` que espera a que centinela (la GitHub App `rufus-centinela`) acabe de revisar un PR y saca lo
que ha dicho del último commit: el check `centinela / PR` y la revisión de Claude de ese commit con sus comentarios en
las líneas. Las revisiones de commits anteriores no salen: pueden hablar de código ya corregido. Si se lanza justo
tras un push desde la rama del PR, espera a que GitHub vea ese commit.

```sh
gh extension install jlopez994/gh-centinela
gh centinela <número> [owner/repo]                    # sin repo, el del directorio actual
gh centinela <número> [owner/repo] --fusionar <sha>   # fusionar con las sugerencias de ese commit sin corregir
```

| Sale con | Qué significa |
|---|---|
| 0 | El check está en verde: centinela fusiona el PR solo cuando acabe el resto del CI |
| 3 | Solo quedan sugerencias medias o bajas: centinela espera un push que las corrija o la confirmación con `--fusionar` |
| 1 | Hay algo crítico, alto o en rojo, o centinela no ha revisado |

`--fusionar` pone la etiqueta `centinela: fusionar`, que también vale puesta a mano en GitHub. Hace falta permiso de
escritura, y solo cuenta para el último commit ya revisado.

Si dice «no ha llegado», centinela no ha revisado ese commit: no fusiones. Solo necesita `sh` y `gh` con sesión iniciada.
