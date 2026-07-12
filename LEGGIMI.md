# Rikazzo 🔥

Gioco iOS (SwiftUI). Un omino cammina in fondo allo schermo e deve schivare
i boiler che piovono dall'alto. Trascina il dito per spostarlo a destra/sinistra.
Più boiler schivi, più il gioco accelera. Se un boiler ti colpisce: BONK.

## Come farlo partire (serve un Mac con Xcode)

### Metodo veloce
1. Xcode → Create New Project → iOS → App
   (Product Name: Rikazzo, Interface: SwiftUI, Language: Swift).
2. Sostituisci il contenuto di `RikazzoApp.swift` e crea/incolla `GameView.swift`
   usando i file nella cartella `Sources`.
3. In *Signing & Capabilities* scegli il tuo Apple ID (anche gratuito).
4. Collega l'iPhone, selezionalo in alto, premi ▶ Run.

### Metodo con XcodeGen
```
brew install xcodegen
cd Rikazzo
xcodegen generate
open Rikazzo.xcodeproj
```
Imposta il Team in Signing e premi Run.

### Senza Mac ma con iPad
Apri l'app **Swift Playgrounds**, crea un'app SwiftUI e incolla il codice:
compila e installa direttamente sull'iPad.

## Compilare GRATIS avendo solo Windows (GitHub Actions)

Non ti serve nessun Mac: GitHub mette a disposizione macchine macOS gratuite.

### Passi
1. Crea un account su github.com (gratis).
2. **New repository** → dagli un nome (es. "rikazzo"), anche privato.
3. Carica TUTTI i file di questa cartella (col pulsante *Add file > Upload files*,
   trascinando anche la cartella `.github`). Se il browser nasconde `.github`,
   crea il file manualmente: *Add file > Create new file* e come nome scrivi
   `.github/workflows/build-ios.yml`, poi incolla il contenuto.
4. Vai sulla scheda **Actions**: la build "Build iOS (unsigned)" parte da sola
   (5-8 minuti su macchina Mac in cloud).
5. Apri la build finita e scarica l'artifact **rikazzo-ipa-unsigned**.

### Installarla sull'iPhone
L'.ipa uscito è NON firmato: va firmato col tuo Apple ID (gratuito) usando,
da Windows, uno di questi:
- **Sideloadly** (sideloadly.io) — colleghi l'iPhone via cavo, trascini l'.ipa,
  metti il tuo Apple ID, Start. L'app dura 7 giorni, poi la ri-firmi in un clic.
- **AltStore / SideStore** — stessa idea, con ri-firma automatica.

Tutto gratis. L'unico limite dell'Apple ID gratuito è la durata di 7 giorni
per installazione.
