# Mittelalter-Mod

Ein Content-Mod für Minecraft Java Edition, gebaut auf [NeoForge](https://neoforged.net/). Themenschwerpunkt: mittelalterliche Blöcke, Items, Waffen, Mobs und Gameplay-Mechaniken.

Dieses Repository nutzt den Hybrid-Workflow aus `app.dev-template` mit einer konsistenten Entwicklungs-Pipeline über Codex, Claude Code und Gemini CLI, damit mehrere Mitwirkende konsistent zusammenarbeiten können. Es bringt:

- eine kanonische Governance-Ebene in `AGENTS.md`
- eine kanonische Spezifikations-Ebene in `openspec/`
- eine kanonische Ausführungsebene in `workflow/`
- dünne Tool-Adapter in `.claude/`, `.gemini/` und `.codex/`

## Stack

- **Modloader:** NeoForge
- **Minecraft-Version:** siehe `gradle.properties` (`minecraft_version`)
- **Sprache/Build:** Java, Gradle

## Repository-Struktur

```text
mittelalter-mod/
├── AGENTS.md
├── README.md
├── CLAUDE.md
├── GEMINI.md
├── docs/
├── openspec/
├── workflow/
├── .claude/
├── .gemini/
├── .codex/
├── build.gradle
├── gradle.properties
└── src/
    ├── main/
    └── test/java/
```

## Voraussetzungen

- Git
- JDK 25 gemäß `build.gradle`. Der Gradle Wrapper ist im Repository enthalten.
- Bash, `python3` (für Workflow-Skripte)
- OpenSpec-Workflow-Skripte in `workflow/scripts/`

Optional:

- Claude Code, Gemini CLI oder Codex als Entwicklungs-Assistent

## Loslegen

```bash
./gradlew test       # führt die JUnit-Tests ohne Spielclient aus
./gradlew build      # führt die Tests aus und baut das Mod-Jar
./gradlew runClient  # startet einen Test-Client mit dem Mod geladen
./gradlew runData    # generiert Daten (Recipes, Loot Tables, ...)
```

GitHub Actions führt `./gradlew build` bei Pushes und Pull Requests mit JDK 25 aus.
Den lokalen Testbericht findest du unter `build/reports/tests/test/index.html`.

## Kanonischer Workflow

### Planung und Change-Definition

- Aktuelles Verhalten liegt in `openspec/specs/`
- Vorgeschlagene Arbeit liegt in `openspec/changes/<change-id>/`
- Archivierte Historie liegt in `openspec/changes/archive/`

### Stand und Übergabe

Pro Aufgabe genügt eine Datei `openspec/changes/<id>/tasks.md` mit einem
Strand-Kopf und den Abschnitten Outcome, Acceptance, Verification und Next.
Die Annahmekriterien sind Checklistenpunkte. Den aktuellen Stand zeigen
`workflow/scripts/phase-status.sh --change <id>` und für die Übersicht
`workflow/scripts/tasks-sync.sh --json` an.

Für eine offene Übergabe den geprüften Stand, Blocker und nächsten Schritt
in derselben Datei festhalten und mit `Workflow-Checkpoint: <id>` sichern.
`Workflow-Complete: <id>` prüft beim Commit die vorgemerkte Fassung.
Die manuelle Prüfung mit `workflow/scripts/change-done.sh --change <id>`
ist optional. Entscheidend bleiben die tatsächlichen Ergebnisse.

### Tool-Adapter

- Claude Code: `.claude/commands/opsx/` und `.claude/agents/`
- Gemini CLI: `.gemini/commands/opsx/`, `.gemini/skills/` und `.gemini/agents/`
- Codex: `.codex/skills/` und optionale globale Prompt-Installation via `scripts/install-codex-prompts.sh`
