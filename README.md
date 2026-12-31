<div align="center">

# Switchblade setup

**Mis atajos, miniapps y scripts para [Switchblade](https://github.com/anomalyco/switchblade) en macOS, con un instalador para llevarlos a otra Mac.**

<img src="docs/path-copied.png" alt="Aviso flotante que aparece al copiar rutas con Option C" width="300">

</div>

## Atajos

| Atajo | Acción |
|---|---|
| `⌃⌥←` / `⌃⌥→` | Ventana a la mitad izquierda / derecha |
| `⌃⌥↑` / `⌃⌥↓` | Ventana a la mitad superior / inferior |
| `⌃⌥↩` | Maximizar la ventana |
| `⌃⌥C` | Centrar la ventana |
| `⌥C` | Copiar la ruta completa de lo seleccionado en Finder |
| `⌥⌘G` | Abrir la carpeta de Finder en Gentle Shell |
| `⌥⌘H` | Abrir la carpeta de Finder en Herdr |
| `⌥⌘O` | Abrir la carpeta de Finder en OpenCode Dev |

`⌥C` copia una ruta por línea si hay varios elementos seleccionados. Si no hay ninguno, copia la carpeta abierta.

## Instalar en otra Mac

1. Instala [Blood](https://github.com/anomalyco/blood), Switchblade y las apps que abren los atajos: Gentle Shell, Herdr y OpenCode Dev.
2. Clona el repo:

   ```sh
   git clone https://github.com/Leoglez10/switchblade-setup.git
   cd switchblade-setup
   ```

3. Cierra Switchblade. El instalador no continúa si está abierto.
4. Ejecuta el instalador desde esta carpeta:

   ```sh
   blood run install.blood
   ```

5. Abre Switchblade. macOS pedirá permiso de **Accesibilidad**, para mover ventanas, y de **control de Finder**, para leer la selección.

> [!WARNING]
> El instalador reemplaza la configuración de Switchblade, las miniapps y los scripts con el mismo nombre. Solo guarda copia de la configuración: `overrides.tsv.bak-install` y `glass.tsv.bak-install`, en `~/.config/switchblade/`. Cada instalación reemplaza la copia anterior.

El instalador se probó en una carpeta temporal y el resultado coincidió con la configuración original. Todavía no se ha probado en otra Mac.

## Guardar cambios

El repo es una copia y **no se actualiza solo**. Después de cambiar un atajo, la apariencia o un script en la Mac, ejecuta desde esta carpeta:

```sh
blood run save.blood
git diff
git commit -am "feat: update hotkeys"
git push
```

Las miniapps van al revés: se edita su código en `apps/` y se vuelve a ejecutar el instalador. Antes de reinstalar, guarda los cambios de la Mac para no perderlos.

## Qué hay en cada carpeta

| En el repo | Se instala en | Contenido |
|---|---|---|
| `config/` | `~/.config/switchblade/` | Atajos (`overrides.tsv`) y apariencia (`glass.tsv`) |
| `scripts/` | `~/Development/raycast-scripts/` | Scripts que abren carpetas en cada app |
| `apps/` | `~/Applications/` | Código de «Copiar ruta» y de las tres «Abrir en…» |

Las «Abrir en…» también aparecen en el menú **Abrir con** de las carpetas en Finder. Sus scripts siguen en `raycast-scripts` porque nacieron en Raycast. No borres esa carpeta: las miniapps la usan.

## Agregar un atajo

Lo más sencillo es crearlo en Switchblade y ejecutar `save.blood`. Para hacerlo a mano, cierra Switchblade y agrega una fila a `~/.config/switchblade/overrides.tsv`, con las columnas separadas por tabuladores:

| Columna | Ejemplo | Significado |
|---|---|---|
| 1 | `H` | Indica que la fila es un atajo |
| 2 | `cmd:window_left_half` | Comando de Switchblade, o `app:` y la ruta de una app |
| 3 | `12` | Suma de modificadores: `⌘` 1, `⇧` 2, `⌥` 4, `⌃` 8 |
| 4 | `123` | Código de tecla de macOS |
| 5 | `⌃⌥←` | Texto que muestra Switchblade |

Este formato se dedujo de Switchblade 0.1.16 y se comprobó en la 0.1.23. Puede cambiar en otra versión.

## Si algo falla

| Problema | Solución |
|---|---|
| El atajo no mueve la ventana | Activa Switchblade en **Ajustes del Sistema → Privacidad y seguridad → Accesibilidad** |
| `⌥C` no copia nada | Permite que «Copiar ruta» controle Finder en **Privacidad y seguridad → Automatización** |
| `⌥C` copia otra ruta | Siempre usa la selección de Finder, aunque estés en otra app |
| Un atajo hace otra cosa | Revisa que Raycast u otra app no tenga asignada la misma combinación |
| «Close Switchblade first» | Cierra Switchblade por completo y repite la instalación |

## Licencia

[MIT](LICENSE)
