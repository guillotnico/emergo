# dashboard

Dashboard web Emergo.

## Initialiser le support web Flutter

Le dossier `web/` natif n'est pas encore généré. Lance une seule fois :

```bash
cd packages/dashboard
flutter create --platforms=web --org fr.altplusun .
```

Cela ajoute `web/index.html`, `web/manifest.json` et les configs
sans écraser `lib/`.

## Lancer

```bash
melos bootstrap
melos gen
cd packages/dashboard
flutter run -d chrome
```
