# Proyecto Flutter con Flavors y Variables de Entorno

# Por: ulises josue quevedo hernandez
## Flavors configurados
- **QA** → `.env.qa`
- **PROD** → `.env.prod`

## APIs usadas
- QA: https://jsonplaceholder.typicode.com/todos/1
- PROD: https://api.quotable.io/random

## Generación de APK firmado
```bash
flutter build apk --flavor qa --release -t lib/main_qa.dart
flutter build apk --flavor prod --release -t lib/main_prod.dart
