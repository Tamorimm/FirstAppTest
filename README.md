# Nom du projet

> Une phrase claire : quel problème ce projet résout, et pour qui.

![CI](https://github.com/TON-COMPTE/TON-REPO/actions/workflows/ci.yml/badge.svg)
![Licence](https://img.shields.io/badge/licence-MIT-blue)

## Démo

- Application en ligne : `https://...`
- Capture ou court GIF : `docs/demo.gif`

## Ce que fait le projet

- Fonctionnalité principale 1
- Fonctionnalité principale 2
- Fonctionnalité principale 3

## Points techniques

| Domaine | Choix |
|---|---|
| Langage | Python 3.13 / TypeScript |
| API | FastAPI |
| Base de données | PostgreSQL |
| Conteneurs | Docker Compose |
| Tests | pytest, Playwright |
| CI | GitHub Actions |

## Lancer en local

```bash
git clone https://github.com/TON-COMPTE/TON-REPO.git
cd TON-REPO
cp .env.example .env
make up
```

L'application est ensuite disponible sur `http://localhost:8000`.

## Commandes utiles

```bash
make install     # installer les dépendances
make run         # démarrer l'application
make test        # tests unitaires
make test-e2e    # tests end-to-end
make lint        # formatage et analyse statique
make typecheck   # vérification des types
make check       # tout ce que la CI exécute
```

## Architecture

```text
.
├── src/            # code applicatif
├── tests/          # tests unitaires et d'intégration
├── tests/e2e/      # parcours Playwright
├── docs/           # architecture et décisions
└── .github/        # intégration continue
```

Les choix structurants et leurs alternatives écartées sont dans `docs/DECISIONS.md`.

## Limites connues

- Ce qui n'est pas encore couvert.
- Ce que je ferais ensuite si le projet continuait.
- Les raccourcis assumés et pourquoi.

## Licence

MIT — voir `LICENSE`.
