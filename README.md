# ED Custom Core (`ed-custom-core`)

Plantilla (`recipe.yaml`, `$engine: 3`) de **txAdmin** para desplegar un servidor FiveM **desde cero** (sin ESX ni QBCore) en **Windows** o **Linux**.

## ¿Qué incluye?
- **Game build:** `3889` (`mp2026_01` - The Kortz Center Heist)
- **Base / DB:** `oxmysql`
- **Suite Overextended:** `ox_lib`, `ox_target`, `ox_inventory` (releases compilados)
- **Apariencia / Voz / Clima:** `illenium-appearance`, `pma-voice`, `cd_easytime`
- **Core inicial:** `[custom]/ed_core` (`fxmanifest.lua`, `config.lua`, `client/cl_main.lua`, `server/sv_main.lua`) + tabla SQL `ed_players`
- **Chat:** `resources_useSystemChat true`
- **Idioma:** Español (`es`) por defecto, con líneas comentadas en `server.cfg` para cambiar rápido a inglés (`en`).

## Orden de carga
```text
oxmysql → ox_lib → ox_target → illenium-appearance → ox_inventory → pma-voice → cd_easytime → ed_core → [custom]
```

## Cómo publicarlo en GitHub y usarlo en txAdmin
1. Crea un repositorio **público** en GitHub llamado **`ed-custom-core`**.
2. Sube el contenido de esta carpeta (`recipe.yaml`, `server.cfg`, `sql/`, `resources/`, `README.md`) a la rama `main`.
3. En `recipe.yaml`, reemplaza `Vicomoe` por tu usuario real de GitHub (aparece en `ed_core`, `sql/ed_core.sql` y `server.cfg`).
4. En **txAdmin** → *Deployment Type* → **Remote URL Template**, pega:
   ```text
   https://raw.githubusercontent.com/Vicomoe/ed-custom-core/main/recipe.yaml
   ```
