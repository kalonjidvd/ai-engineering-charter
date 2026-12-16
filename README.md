# AI Engineering Charter

> **AI proposes. Evidence challenges. Engineering decides. Tests verify. Humans remain accountable.**

Un modèle réutilisable pour travailler avec plusieurs assistants IA (GitHub Copilot, Claude Code, ChatGPT, Codex, Gemini…) sur un même dépôt, sans perdre le contrôle de l'architecture ni la compréhension du code.

*English summary below.*

---

## Pourquoi ce modèle

Les assistants IA de code écrivent vite. Le risque n'est pas qu'ils écrivent du mauvais code, mais que :

- chaque outil suive des règles différentes, ou des copies de règles qui divergent ;
- une supposition soit présentée comme un fait vérifié (« les tests passent ») ;
- un test qui échoue soit supprimé ou affaibli pour obtenir un build vert ;
- une décision d'architecture soit prise silencieusement par l'IA ;
- le développeur livre du code qu'il ne comprend plus.

Ce modèle répond à ces risques avec quelques principes simples.

## Principes clés

| Principe | Ce que ça change |
|---|---|
| **Une seule source de vérité** | `AGENTS.md` est lu par Copilot, Codex et (via import) Claude Code. Plus de règles dupliquées. |
| **Étiquettes de preuve** | Chaque affirmation importante est marquée `OBSERVED`, `INFERRED`, `PROPOSED` ou `VERIFIED`. |
| **Trois modes de travail** | `APPRENTICESHIP`, `PAIR ENGINEERING`, `DELEGATED ENGINEERING` : l'IA sait quand guider et quand exécuter. |
| **Autorité humaine** | Les ADR créés par l'IA restent `PROPOSED`. Aucun merge, aucun déploiement automatique. |
| **Architecture exécutable** | Une décision = un ADR + un diagramme + un test d'architecture, en précisant ce que le test ne vérifie pas. |
| **TDD non négociable** | RED → GREEN → REFACTOR. Interdiction de supprimer ou d'affaiblir un test pour passer au vert. |
| **Apprentissage** | Chaque PR contient des notes pédagogiques : le développeur doit pouvoir expliquer le changement. |

## Contenu

```
.
├── AGENTS.md                         # Règles communes à tous les agents (source de vérité)
├── CLAUDE.md                         # Importe AGENTS.md + spécificités Claude Code
├── .github/
│   ├── copilot-instructions.md       # Spécificités GitHub Copilot (chat, agent cloud, revue)
│   ├── pull_request_template.md      # Modèle de PR avec preuves et notes pédagogiques
│   └── instructions/                 # Règles par chemin pour Copilot (applyTo)
│       ├── tests.instructions.md
│       ├── external-integrations.instructions.md
│       └── read-only-module.instructions.md
├── .claude/rules/                    # Mêmes règles pour Claude Code (générées)
├── docs/
│   ├── adr/ADR-000-template.md       # Modèle d'Architecture Decision Record
│   └── engineering/
│       ├── ENGINEERING_CHARTER.md    # Charte complète (référence humaine)
│       └── CHECKPOINT_TEMPLATE.md    # Bilan de fin de session
├── prompts/
│   └── chat-project-instructions.md  # À coller dans un Projet ChatGPT / Claude.ai
├── scripts/
│   └── sync-claude-rules.sh          # Génère .claude/rules depuis .github/instructions
└── examples/java-spring/             # Exemple rempli (Java 21, Spring Boot, ArchUnit)
```

## Quel outil lit quoi

| Outil | Fichiers lus |
|---|---|
| GitHub Copilot | `.github/copilot-instructions.md`, `AGENTS.md`, `.github/instructions/*.instructions.md` |
| Claude Code | `CLAUDE.md` (qui importe `AGENTS.md`), `.claude/rules/*.md` |
| Codex CLI | `AGENTS.md` |
| ChatGPT / Claude.ai (web) | Rien dans le dépôt : coller `prompts/chat-project-instructions.md` dans les instructions du Projet |

Le support exact varie selon l'outil et sa version. Vérifiez la documentation officielle, par exemple [GitHub Copilot — custom instructions support](https://docs.github.com/en/copilot/reference/custom-instructions-support).

## Utilisation

1. Copiez les fichiers à la racine de votre dépôt.
2. Remplacez tous les marqueurs `{{...}}` :
   ```bash
   grep -rn "{{" .
   ```
3. Gardez dans `AGENTS.md` §5 seulement 3 à 7 invariants **précis et vérifiables**.
4. Adaptez les globs `applyTo` dans `.github/instructions/`, puis synchronisez les règles Claude :
   ```bash
   ./scripts/sync-claude-rules.sh
   ```
5. Supprimez ce dont vous n'avez pas besoin (par exemple `read-only-module` si votre projet n'a pas de tableau de bord).
6. Vérifiez : demandez à chaque outil « Quelles instructions as-tu chargées pour ce dépôt ? ».

## Bonnes pratiques

- **Court bat long.** Les fichiers d'instructions sont chargés à chaque session. La charte complète reste un document humain.
- **Les commandes d'abord.** Un agent qui connaît la commande de build et de test se trompe beaucoup moins.
- **Le texte ne remplace pas les outils.** Protégez vos branches dans GitHub, bloquez les secrets avec un scanner, imposez vos frontières avec des tests d'architecture.
- **Faites évoluer par PR.** Toute modification de ces fichiers passe par une revue humaine.

---

## English summary

A reusable template for working with several AI coding assistants on the same repository while keeping architectural control and code understanding.

- `AGENTS.md` is the single source of truth; `CLAUDE.md` imports it; Copilot gets a thin specific file.
- Claims are labelled **OBSERVED / INFERRED / PROPOSED / VERIFIED**.
- Three working modes: **Apprenticeship, Pair Engineering, Delegated Engineering**.
- AI-written ADRs stay `PROPOSED`; no automatic merge or deployment.
- Architecture is executable: ADR + diagram + architecture test, stating what the test does not verify.
- Strict TDD: never delete or weaken a failing test.

**Quick start:** copy the files, replace every `{{...}}` placeholder, run `./scripts/sync-claude-rules.sh`, then ask each tool which instructions it loaded.

---

## Licence

[MIT](LICENSE) — libre d'utilisation, de modification et de partage.

Créé par **KALONJI David**. Les contributions et retours d'expérience sont les bienvenus via les issues et pull requests.
