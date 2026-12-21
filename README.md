# Pacific Court · Del píxel al tiro

Material educativo de TechHalla. Aquí puedes copiar los prompts en inglés y experimentar con una parte del código de Pacific Court en Godot. El ejercicio es autónomo y usa fichas geométricas y cuatro personajes ficticios. El paquete incluye el laboratorio de tiro, sin las plantillas reales, la música ni el juego completo.

## Bubba · 42

[<img src="assets/Bubba42.png" width="300" alt="Bubba con el dorsal 42 sobre croma verde">](assets/Bubba42.png)

[Descargar el PNG de Bubba](https://raw.githubusercontent.com/wiskonsin/pacific-court-lab/main/assets/Bubba42.png) · [Personalizar el personaje](prompts/jugador/01-bubba.txt)

El PNG es un ejemplo estático creado con ChatGPT Images a partir de una pose de referencia. El prompt 01 está adaptado para empezar solo con texto. Si cambias el dorsal, actualízalo también en el prompt de agarre. En Godot, Bubba sigue representado por una ficha.

## Empieza aquí

1. **Quiero animar un jugador.** Descarga [Bubba42.png](assets/Bubba42.png) o crea tu propio personaje con [el prompt de Bubba](prompts/jugador/01-bubba.txt), crea el [balón](prompts/jugador/02-balon.txt) y combina ambas imágenes con [agarre](prompts/jugador/03-agarre.txt) en Nano Banana 3. Pasa el resultado a Kling 4.5 Preview con [bote breve](prompts/movimiento/04-bote-corto.txt). Las herramientas de generación pueden requerir créditos.
2. **Quiero montar la pista.** Ve a [Cancha](#cancha). Aplica la textura sobre tu plano, proyecta las líneas y añade público, canasta y jugadores en capas. Si el aro tapa el balón demasiado pronto, separa el borde delantero.
3. **Quiero probar el código.** En GitHub descarga Code → Download ZIP y descomprime. Importa [godot/project.godot](godot/project.godot) en Godot 4.4.1 y pulsa F5. Funciona sin modelos, claves ni descargas adicionales de recursos.

## Experimento de tiro

Muévete con las flechas, pasa con P y mantén espacio hasta que el indicador llegue al verde. Suelta para tirar. Prueba primero desde el inicio y después junto al rival. Observa cómo cambia la ventana de acierto y cuánto vale el tiro.

En [tiro.gd](godot/tiro.gd), busca `project` para la perspectiva y `points_at` para las líneas de dos y tres. `green_width` simplifica la presión defensiva del juego. `lock_release` conserva la dificultad al soltar. Cambia el factor `.30` de la ventana a `.15` y prueba otra vez. [test.gd](godot/test.gd) comprueba puntuación, pase, acierto y fallo con `godot --headless --path godot --script test.gd` desde la raíz.

## Biblioteca de prompts

[Jugador](#jugador) · [Movimiento](#movimiento) · [Cancha](#cancha) · [Arte](#arte) · [Retratos](#retratos) · [Música](#musica)

Hay 30 entradas y 28 textos distintos. Bubba y Brisa comparten un prompt de retrato, y Faro y Duna otro. Cambia la imagen de referencia para cada personaje.

Pulsa un título para abrir el texto limpio. **Original** conserva el texto documentado. **Adaptado** cambia la identidad, el dorsal o la equipación. **Reconstruido** reproduce las instrucciones de la demostración y puede diferir de la sesión original. Bubba está incluido. Para el resto de referencias puedes usar tus propias imágenes. Los movimientos sin registro verificable quedan fuera.

## Jugador

| Prompt | Versión | Uso |
|---|---|---|
| [01 · Bubba sin balón](prompts/jugador/01-bubba.txt) | Adaptado | Texto a imagen. Guarda el PNG entero, con ambos pies visibles. |
| [02 · Balón común](prompts/jugador/02-balon.txt) | Original | Genera una vez y reutiliza en las poses. |
| [03 · Agarre a dos manos](prompts/jugador/03-agarre.txt) | Adaptado | Imagen 1 = Bubba sin balón. Imagen 2 = balón recortado. Comprueba las manos y el apoyo. |
| [15 · Brisa · cinta](prompts/jugador/15-brisa.txt) | Adaptado | Aporta tu propio personaje ficticio como referencia. |
| [16 · Duna · pelo](prompts/jugador/16-duna.txt) | Adaptado | Aporta tu propio personaje ficticio como referencia. |
| [17 · Faro · proporciones](prompts/jugador/17-faro.txt) | Adaptado | Aporta tu propio personaje ficticio como referencia. |

## Movimiento

| Prompt | Versión | Uso |
|---|---|---|
| [04 · Bote breve](prompts/movimiento/04-bote-corto.txt) | Reconstruido | Misma pose de agarre al inicio y al final. |
| [05 · Bote en bucle](prompts/movimiento/05-bote.txt) | Reconstruido | Agarre en ambos extremos. Vigila los pies. |
| [06 · Bote del hilo](prompts/movimiento/06-bote-x.txt) | Reconstruido | Agarre al principio y al final. Verifica dorsal y balón. |
| [07 · Mate entre las piernas](prompts/movimiento/07-mate.txt) | Reconstruido | Encuadre amplio. Empieza con balón y termina sin él. Deja espacio para el salto. |

## Cancha

| Prompt | Versión | Uso |
|---|---|---|
| [08 · Playa](prompts/cancha/08-pacific.txt) | Original | Fondo panorámico. |
| [09 · Público](prompts/cancha/09-fans.txt) | Original | Separa las figuras tras generar. |
| [10 · Canasta](prompts/cancha/10-basket.txt) | Original | Separa el aro frontal para pasar el balón por detrás. |
| [11 · Suelo](prompts/cancha/11-surface.txt) | Original | Usa un plano cenital de tu cancha. |
| [12 · Banda](prompts/cancha/12-sideline.txt) | Original | Separa los elementos antes de componer. |
| [13 · Banco en contraplano](prompts/cancha/13-rear.txt) | Original | Usa el banco de la banda como referencia. |
| [14 · Perímetro](prompts/cancha/14-apron.txt) | Original | Textura del borde de pista. |

## Arte

| Prompt | Versión | Uso |
|---|---|---|
| [18 · Árbitra](prompts/arte/18-official.txt) | Original | 1:1 · 1k · Requiere referencia propia. |
| [19 · Título](prompts/arte/19-title.txt) | Original | 16:9 · 1k |
| [20 · Atardecer](prompts/arte/20-sunset.txt) | Original | 16:9 · 1k |
| [21 · Destello](prompts/arte/21-flash.txt) | Original | 1:1 · 1k |
| [22 · Humo](prompts/arte/22-smoke.txt) | Original | 1:1 · 1k |

## Retratos

| Prompt | Versión | Uso |
|---|---|---|
| [23 · Retrato de Bubba](prompts/retratos/23-bubba.txt) | Original | 1:1 · 1k · Usa tu personaje como referencia. |
| [24 · Retrato de Brisa](prompts/retratos/24-brisa.txt) | Original | 1:1 · 1k · Usa tu personaje como referencia. |
| [25 · Retrato de Faro](prompts/retratos/25-faro.txt) | Original | 1:1 · 1k · Usa tu personaje como referencia. |
| [26 · Retrato de Duna](prompts/retratos/26-duna.txt) | Original | 1:1 · 1k · Usa tu personaje como referencia. |

<a id="musica"></a>

## Música original en Suno

Abre cada texto y pégalo en **Styles**. Usa el nombre del tema como título y el modo instrumental. Es el texto completo que se introdujo en Suno. Cada generación puede sonar diferente.

| Prompt | Escena | Qué escuchar |
|---|---|---|
| [27 · Select Side](prompts/suno/27-select-side.txt) | Selección | 96 BPM · deja espacio para los botones |
| [28 · Blacktop](prompts/suno/28-blacktop.txt) | Partido | 108 BPM · escucha el bote por encima de la base |
| [29 · Pier Break](prompts/suno/29-pier-break.txt) | Descanso | 120 BPM · cuenta ocho tiempos para el baile |
| [30 · Overtime](prompts/suno/30-overtime.txt) | Segunda parte | 112 BPM · cambio de energía al volver a pista |
