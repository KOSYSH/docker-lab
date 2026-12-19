# Lab 9 — Création d’images avec Dockerfile et Podman

## Préparation de l’application

![Projet Docker dans le terminal VS Code](captures/01-prerequis.png)

Podman est disponible et le dossier `docker-lab` contient les fichiers de l’exercice.

![Application Flask dans VS Code](captures/02-application.png)

L’application définit la page d'accueil et la route `/health`. Le serveur écoute sur le port 5000.

![Dépendances Python](captures/03-requirements.png)

Le projet utilise Flask dans la version 2.3.0.

## Création de l’image

![Premier Dockerfile dans VS Code](captures/04-dockerfile.png)

Le Dockerfile prépare l’environnement Python, installe les dépendances et définit le lancement de l’application.

![Construction de la première image](captures/05-premier-build.png)

Podman exécute les instructions du Dockerfile et crée l’image `ma-application:1.0`.

![Liste des images de l’application](captures/06-image.png)

L’image construite apparaît avec son identifiant, son tag et sa taille.

![Ajout du tag stable](captures/07-tag.png)

Les tags `1.0` et `stable` désignent la même image.

![Suppression du tag stable](captures/08-tag-supprime.png)

Le tag stable est supprimé et l’image 1.0 reste disponible.

## Lancement et vérification

![Lancement du conteneur](captures/09-conteneur-v1.png)

L’application est lancée en arrière-plan avec le port 8080 associé au port 5000.

![État du conteneur et mapping](captures/10-verification.png)

Le conteneur est actif et son port est publié.

![Première page Flask dans Chrome](captures/11-accueil.png)

La page d'accueil affiche le message et la version de l’application.

![Route de santé dans Chrome](captures/12-health.png)

La route `/health` renvoie OK.

![Logs de Flask](captures/13-logs.png)

Les logs affichent le démarrage du serveur et les requêtes reçues.

![Arrêt du conteneur](captures/14-arret.png)

Le conteneur est arrêté.

![Suppression du conteneur](captures/15-suppression.png)

Le conteneur arrêté est supprimé.

## Modification et cache

![Message modifié dans VS Code](captures/16-app-modifiee.png)

Le message d’accueil devient « Hello, Docker Optimisé! ».

![Reconstruction avec le cache](captures/17-cache.png)

Podman réutilise les couches existantes des dépendances et reconstruit le code modifié.

![Lancement de l’image 1.1](captures/18-conteneur-v2.png)

Un nouveau conteneur est créé à partir de l’image 1.1.

![Nouvelle version dans Chrome](captures/19-accueil-v2.png)

La page affiche le message modifié.

![Construction sans cache](captures/20-sans-cache.png)

L’option `--no-cache` reconstruit toutes les couches de l’image 1.2.

## Fichier .dockerignore

![Fichiers copiés avant exclusion](captures/21-contexte-avant.png)

L'image 1.2 contient les fichiers du contexte de construction.

![Fichier .dockerignore dans VS Code](captures/22-dockerignore.png)

Le fichier exclut les éléments inutiles, dont les captures de documentation.

![Construction avec .dockerignore](captures/23-build-ignore.png)

L’image 1.3 est reconstruite avec les exclusions.

![Fichiers copiés après exclusion](captures/24-contexte-apres.png)

Le répertoire de l’application contient les fichiers nécessaires à son exécution.

![Comparaison de l’espace occupé dans /app](captures/25-comparaison-contexte.png)

Le contenu copié dans le répertoire /app passe de 906 à 390 octets.

## Optimisation de l’image

![Dockerfile optimisé dans VS Code](captures/26-dockerfile-optimise.png)

Le Dockerfile utilise l’image Python slim et nettoie le cache de pip après l’installation.

![Construction de l’image optimisée](captures/27-build-optimise.png)

La construction de l’image 1.4 se termine avec succès.

![Comparaison des images](captures/28-images-finales.png)

Les cinq versions affichent une taille de 146 Mo.

![Historique des couches](captures/29-couches.png)

L’historique permet de voir la taille des couches de l’image optimisée.

![Conteneur final](captures/30-conteneur-final.png)

Le conteneur final fonctionne à partir de l’image 1.4.

![Page finale dans Chrome](captures/31-accueil-final.png)

L’application optimisée répond sur le port 8080.

![Route de santé finale](captures/32-health-final.png)

La route de santé renvoie toujours OK.
