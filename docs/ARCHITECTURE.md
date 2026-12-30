# Architecture

## Vue d'ensemble

```text
Client (navigateur / CLI)
        |
        v
   API (FastAPI)
        |
   +----+----+
   |         |
   v         v
PostgreSQL   Services externes
             (APIs, stockage objet)
```

## Composants

| Composant | Rôle | Technologie |
|---|---|---|
| API | Expose les routes métier | FastAPI |
| Base | Persistance des données | PostgreSQL |
| Environnement | Exécution reproductible | Docker Compose |
| Tests | Unitaires, intégration, E2E | pytest, Playwright |
| CI | Contrôles automatiques | GitHub Actions |

## Flux principal

1. Le client appelle une route de l'API.
2. La route valide la requête puis délègue au service métier.
3. Le service lit ou écrit dans la base.
4. La réponse est sérialisée et journalisée.

## Décisions et compromis

Les choix structurants sont consignés dans `docs/DECISIONS.md`.

## Limites actuelles

- Ce qui n'est pas encore traité.
- Ce qui serait nécessaire pour passer en production.
