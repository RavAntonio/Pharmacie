# Gestion Pharmacie

Application web JSP/Java pour la gestion des produits, ventes, commissions et prix d'une pharmacie.

## Structure

- `src/main/java/utils/` : modele Java et acces aux donnees
- `src/main/webapp/jsp/forms/` : formulaires
- `src/main/webapp/jsp/lists/` : pages de consultation
- `src/main/webapp/actions/` : traitements des formulaires
- `src/main/webapp/assets/` : CSS, JavaScript, images et fontes
- `src/main/webapp/WEB-INF/` : configuration et bibliotheques du serveur
- `database/` : scripts SQL
- `docs/legacy/` : fichiers binaires historiques conserves sans participation au build

## Configuration

La connexion PostgreSQL utilise les variables d'environnement suivantes :

- `DB_URL` (defaut : `jdbc:postgresql://localhost:5432/pharmacie`)
- `DB_USER` (defaut : `postgres`)
- `DB_PASSWORD` (aucune valeur par defaut)

## Build

```bash
mvn clean package
```

Le fichier deployable est genere dans `target/gestion-pharmacie.war`.
