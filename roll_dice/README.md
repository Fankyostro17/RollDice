# Roll Dice

Un’applicazione Flutter che permette di lanciare un dado virtuale a sei facce utilizzando l’accelerometro del dispositivo e gesti touch.

## Funzionalità

- **Lancio del dado con scuotimento (shake)**: Scuoti il dispositivo per generare un nuovo numero casuale.
- **Tap per lanciare**: Tocca lo schermo per lanciare nuovamente il dado.
- **Double tap per resettare**: Imposta il valore del dado a 1.
- **Swipe verticale verso l’alto**: Apre la schermata della cronologia dei lanci.
- **Icone personalizzate**: Ogni valore del dado è rappresentato da un'icona personalizzata.

## Come usare

1. Scarica l'APK dal repository o compila il progetto con Flutter.
2. Installa l'app sul tuo dispositivo. Apri l’app e inizia a tirare dadi!

## Tecnologie utilizzate

- **Flutter** (SDK 3.x+)
- **sensors_plus**: Per l’accesso all’accelerometro.
- **Custom Icons**: Font personalizzato per le icone del dado.

## Requisiti

- Dispositivo Android con supporto ai sensori di movimento.
- Flutter SDK installato (per compilare il progetto).

## Struttura del progetto
    lib/
    ├── main.dart
    ├── screens/
    │ ├── dice_shaker_screen.dart
    │ └── history_screen.dart
    └── CustomIcons/
    ├── fonts/
    │ └── CustomIcons.ttf
    ├── CustomIcons.dart
    └── config.json

## Autori

Thomas Fanciullacci

## Licenza
MIT Licence