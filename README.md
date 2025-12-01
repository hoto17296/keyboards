# Keyboards

## New Keyboard
``` console
$ docker compose run --rm qmk new-keyboard
```

## Compile (QMK)
``` console
$ docker compose run --rm qmk compile -kb <keyboard> -km <keymap>
```

## Compile (Vial QMK)
``` console
$ docker compose run --rm vial <keyboard>:<keymap>
```