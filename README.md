# FishBlast

Ein 2D-Tap-Shooter für Android, entwickelt mit **Godot Engine 4** und **GDScript**. Im Stil eines virtuellen Aquariums ziehen Fische unterschiedlicher Größe und Geschwindigkeit vorbei, die per Touch abgeschossen werden müssen. Strafobjekte (z. B. Kugelfische/Bomben) ziehen Punkte ab, während aggressive Gegner auf den Spieler zuschwimmen und Leben kosten, wenn sie nicht rechtzeitig getroffen werden.

---

## Projektstruktur

Das Projekt folgt einer komponenten- und featurebasierten Architektur mit strikter Trennung zwischen Spiellogik (Code) und Balancing-Daten (`Custom Resources`):

```text
res://
├── assets/                 # Grafiken (PNGs für Hintergrund und Entitäten)
│   ├── background/
│   └── entities/
├── core/                   # Globale Singletons (Autoloads)
│   ├── game_state.gd       # Verwaltet Punkte, Leben, Level-Fortschritt und Game-Over-Status
│   ├── save_manager.gd     # Persistente Highscore-Speicherung unter user://savegame.cfg
│   └── signals.gd          # Zentraler Event-Bus zur Entkopplung von Logik und UI
├── entities/               # Spielobjekte & datengetriebene Konfigurationen
│   ├── swim_entity.tscn    # Universelle Szenen-Vorlage für alle schwimmenden Objekte
│   ├── swim_entity.gd      # Basis-Logik (Bewegung, Angriffs-Skalierung, Touch-Erkennung)
│   ├── entity_config.gd    # Resource-Bauplan (@export-Felder für Geschwindigkeit, Punkte etc.)
│   └── configs/            # Konkrete Daten-Dateien (.tres) pro Fisch-/Gegnertyp
├── spawner/                # Wellen- und Spawn-Generator
│   ├── spawner.tscn
│   └── spawner.gd
├── ui/                     # Benutzeroberfläche (HUD, Punkte, Leben, Game Over)
│   ├── hud.tscn
│   └── hud.gd
└── main.tscn               # Hauptszene (führt Aquarium, Spawner und UI zusammen)
```

## Installation & Entwicklungsumgebung (PC / Laptop)

### 1. Benötigte Software

#### Godot Engine 4 (Standard-Version, kein .NET erforderlich):

* Download unter: godotengine.org
* Die ZIP-Datei entpacken und die ausführbare Datei direkt starten (keine Installation nötig).

#### OpenJDK 17 (Java Development Kit)

* Erforderlich für das Signieren und Paketieren von Android-Builds (APKs).
* Download z. B. über Adoptium / Eclipse Temurin JDK 17 [https://adoptium.net/] 

#### Android SDK (Command-line Tools)

* Download der Command line tools only unter developer.android.com/studio.
* Über den sdkmanager folgende Pakete installieren: sdkmanager "platform-tools" "platforms;android-34" "build-tools;34.0.0" (bash)

#### Godot Export-Templates & Pfade konfigurieren

* In Godot unter Editor → Export-Vorlagen verwalten die passenden Templates für die installierte Godot-Version herunterladen.
* Unter Editor → Editoreinstellungen → Export → Android die lokalen Pfade zum Java SDK und Android SDK hinterlegen.

### 2. Repository klonen & starten
git clone [https://github.com/](https://github.com/)<DEIN-USERNAME>/FishBlast.git

* Godot starten und im Projektmanager auf Importieren klicken.
* Die project.godot-Datei im geklonten Ordner auswählen und das Projekt öffnen.
* Zum Testen auf dem PC reicht ein Klick auf Projekt ausführen (F5) – Touch-Eingaben werden automatisch durch Linksklicks mit der Maus simuliert.

## Mobile Installation (Android)

### Variante A: Direktes Deployment über USB (One-Click-Deploy)

* Auf dem Android-Smartphone unter Einstellungen → Über das Telefon 7x auf die Build-Nummer tippen, um die Entwickleroptionen freizuschalten.
* In den Entwickleroptionen das USB-Debugging aktivieren.
* Smartphone per USB-Kabel mit dem PC verbinden und die Debugging-Anfrage auf dem Handy bestätigen.
* In Godot unter Projekt → Exportieren eine Android-Vorlage hinzufügen.
* Oben rechts in der Godot-Toolbar auf das Remote-Debug / Android-Symbol klicken. Godot kompiliert das Projekt, installiert die APK automatisch auf dem Smartphone und startet das Spiel.

### Variante B: Manuelle APK-Installation
* In Godot unter Projekt → Exportieren → Android auf Projekt exportieren klicken und eine FishBlast.apk speichern.
* Die .apk-Datei auf das Smartphone übertragen und über den Dateimanager installieren (Installation aus unbekannten Quellen ggf. zulassen).

## To-Do / Roadmap
* [ ] Grafik-Assets integrieren:
  * Kenney Fish Pack (CC0 / Public Domain) herunterladen und unter res://assets/entities/ sowie res://assets/background/ ablegen.
  * Alternativ weitere Unterwasser-Sprites von itch.io (Free 2D Fish Assets) prüfen.
* [ ] Entity-Konfigurationen (.tres) anlegen: Standard-Fische, schnelle Bonus-Fische, Strafobjekte (Kugelfisch/Bombe) und Angreifer-Fische (Hai) im Ordner res://entities/configs/ erstellen.
* [ ] Spawner implementieren (spawner.gd): Zufälliges Spawnen an den Bildschirmrändern mit Level-Skalierung (Spawn-Intervall und Geschwindigkeits-Multiplikator).
* [ ] HUD & Game-Over-Screen (ui/hud.tscn): Anzeige für aktuellen Score, Highscore, verbleibende Leben und Neustart-Button bauen.
* [ ] Main-Szene (main.tscn) verknüpfen: Hintergrund, Spawner und HUD zusammenführen.


