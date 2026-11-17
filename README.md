# gh-centinela

Extensión de `gh` que espera a que centinela (la GitHub App `rufus-centinela`) acabe de revisar un PR y saca lo
que ha dicho: el check `centinela / PR` y la revisión de Claude con sus comentarios en las líneas.

```sh
gh extension install jlopez994/gh-centinela
gh centinela <número> [owner/repo]   # sin repo, el del directorio actual
```

Sale con 0 solo si el check queda en verde. Un `neutral` significa que Claude ve algo crítico o alto sin corregir.
Si dice «no ha llegado», centinela no ha revisado ese commit: no fusiones. Solo necesita `sh` y `gh` con sesión iniciada.
