# Dolphin Dark Fantasy Edition

![Logo Obsidian Dragon](assets/dragon-icon.png)

[English](README.md) · [Personalización](docs/CUSTOMIZATION.md)

## Vista previa personalizada

![Dolphin Dark Fantasy en Arch Linux](screenshots/dolphin-dark-fantasy-showcase.png)

Captura real de la aplicación con un fondo personalizado en Arch Linux y Hyprland. El fondo ilustrado no está incluido en el release publicado.

## ¿Qué es Dolphin?

[Dolphin](https://apps.kde.org/dolphin/) es el gestor de archivos gráfico, libre y de código abierto de KDE. Permite explorar, buscar, copiar, mover y organizar archivos, usar pestañas, vistas divididas, previsualizaciones y ubicaciones de red.

## ¿Qué hace este proyecto?

Es una extensión visual experimental en C++17 y Qt6 para el Dolphin instalado. Añade un fondo interno, marcos SVG góticos y detalles violetas. Conserva los iconos de archivos y carpetas del sistema, y utiliza el dragón únicamente para identificar el lanzador temático. No es un fork ni un reemplazo de Dolphin, ni un tema global del escritorio.

## Instalación

En Arch Linux necesitas Dolphin Qt6, qt6-base, qt6-svg, CMake, GCC, Python 3 y Bash. Descarga el paquete de Releases, extráelo y ejecuta desde el directorio extraído:

```bash
sha256sum -c SHA256SUMS
bash install.sh
```

El instalador no necesita sudo y exige compilar y aprobar una prueba Qt offscreen. Abre Dolphin Dark Fantasy desde el menú o ejecuta `~/.local/share/dolphin-dark-fantasy-v0.1.2/run.sh`. Conserva Dolphin original como respaldo. Las preferencias de Dolphin son compartidas; el aislamiento es visual, no de seguridad.

## Personalización

Sustituye `~/.local/share/dolphin-dark-fantasy-v0.1.2/assets/background.jpg` por tu imagen JPEG. Edita `assets/theme.qss` instalado para modificar colores y controles, `assets/frame.svg` para los marcos, o el archivo `src/style.cpp` del código fuente para cambiar la paleta o escalado (requiere recompilar). Reinicia la aplicación tras los cambios. La guía completa está en [CUSTOMIZATION.md](docs/CUSTOMIZATION.md).

## Desinstalación

Cierra la ventana temática y ejecuta `~/.local/share/dolphin-dark-fantasy-v0.1.2/uninstall.sh`. No se desinstala Dolphin original ni se eliminan archivos personales.

## Estado

Versión alfa. La v0.1.0 se compiló y cargó en Arch Linux, Hyprland 0.57.2, Dolphin 26.08.3. La v0.1.2-alpha compiló correctamente y superó su prueba automatizada de Qt6 en Arch Linux. No se promete fidelidad exacta al concepto ni soporte universal. El fondo público es una ilustración geométrica original; la imagen privada de goblins no se redistribuye por derechos no verificados. [Licencia y recursos](ASSETS.md).
