# Plateforme DevOps — Documentation technique

## 1. Présentation du projet

Ce projet consiste à construire une plateforme DevOps locale permettant d'automatiser le déploiement et la supervision d'une API à l'aide de Kubernetes et d'outils d'intégration et de déploiement continus (CI/CD).

L'infrastructure repose sur un cluster Kubernetes local créé avec **Kind**. Son installation est automatisée avec **Terraform**. Les applications et les composants de la plateforme sont déployés à l'aide de **Helm**, **Kustomize** et **ArgoCD**.

Une chaîne GitHub Actions permet de construire une image Docker, de la scanner et de la publier sur GitHub Container Registry (GHCR).

La plateforme comprend également :
- Une API développée avec Flask.
- Deux environnements Kubernetes : dev et prod.
- Un déploiement GitOps avec ArgoCD.
- La gestion des secrets avec Sealed Secrets.
- La supervision avec Prometheus et Grafana.
- Des règles de supervision et une alerte SLO.

---

# 2. Prérequis matériels et logiciels

## 2.1. Configuration matérielle

Configuration utilisée pour le projet :

- Windows 10.
- WSL2 activé.
- Ubuntu installé dans WSL2.
- Docker Desktop.
- 4 processeurs alloués à WSL2.
- 8 Go de mémoire vive alloués à WSL2.
- 4 Go de mémoire d'échange (swap).

La plateforme utilise plusieurs composants Kubernetes. Il est donc recommandé de disposer de suffisamment de mémoire disponible.

## 2.2. Logiciels nécessaires

| Logiciel | Fonction |
|---|---|
| Docker Desktop | Exécuter les conteneurs et fournir le moteur Docker. |
| WSL2 | Exécuter un environnement Linux sous Windows. |
| Ubuntu | Environnement de travail en ligne de commande. |
| Git | Gérer le code source et les versions du projet. |
| Terraform | Créer et configurer l'infrastructure. |
| Kind | Créer un cluster Kubernetes local. |
|