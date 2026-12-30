# Projet

<Une ligne : ce que fait ce dépôt.>

## Commandes

- Installer : `make install`
- Lancer : `make run`
- Test ciblé Python : `uv run pytest tests/<fichier> -q`
- Tests Python : `make test`
- Types : `make typecheck`
- Lint : `make lint`
- E2E ciblé : `npx playwright test tests/e2e/<fichier>`

## Méthode

- Lire d'abord les fichiers directement concernés, jamais tout le dépôt.
- Pour un changement transversal, proposer un plan court avant de coder.
- Produire le plus petit diff correct.
- Exécuter d'abord les tests ciblés, la suite complète seulement si le changement est transversal.
- Ne jamais inventer une API, une dépendance ou un nom de fichier.
- Mettre à jour la documentation quand un comportement change.

## Sécurité

- Ne jamais lire `.env`, `.env.*` ni `secrets/`.
- Ne jamais afficher un secret, un token ou une chaîne de connexion.
- Ne jamais modifier la production.
- Demander confirmation avant push, déploiement, migration ou suppression de données.
- Ne jamais fusionner directement dans `main`.

## Fin de tâche

Répondre en dix lignes maximum :

1. fichiers modifiés ;
2. contrôles exécutés et résultat ;
3. hypothèses faites ;
4. risques ou limites restants.
