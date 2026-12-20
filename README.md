# gh-centinela

Extensión de `gh` que espera a que centinela (la GitHub App `rufus-centinela`) acabe de revisar un PR y saca lo
que ha dicho del último commit: el check `centinela / PR` y la revisión de Claude de ese commit con sus comentarios en
las líneas. Las revisiones de commits anteriores no salen: pueden hablar de código ya corregido. Si se lanza justo
tras un push desde la rama del PR, espera a que GitHub vea ese commit.

```sh
gh extension install jlopez994/gh-centinela
gh centinela <número> [owner/repo]   # sin repo, el del directorio actual
```

Sale con 0 solo si el check queda en verde. Un `neutral` significa que Claude ve algo crítico o alto sin corregir.
Si dice «no ha llegado», centinela no ha revisado ese commit: no fusiones. Solo necesita `sh` y `gh` con sesión iniciada.
