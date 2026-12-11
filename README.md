# Groupe 5 – Moteur d'inférence

## 1. Présentation du projet

Ce module constitue le moteur d'inférence d'un système expert médical à vocation pédagogique, développé dans le cadre du projet de systèmes formels.

Son rôle est d'exploiter les faits fournis par l'utilisateur et les règles contenues dans les trois bases de connaissances afin de construire des hypothèses diagnostiques.

Le moteur est conçu pour fonctionner avec plusieurs bases de connaissances :
- Base des maladies fébriles ;
- Base des maladies respiratoires ;
- Base des maladies digestives.

Il ne contient pas lui-même l'ensemble des connaissances médicales. Il applique les règles définies dans les bases de connaissances qui lui sont fournies.

## 2. Objectif du module

L'objectif principal est de développer un moteur capable de :

- Recevoir les faits concernant un patient fictif ;
- Charger et exploiter les règles des bases de connaissances ;
- Vérifier les conditions de déclenchement des règles ;
- Déduire de nouveaux faits et construire des hypothèses ;
- Éviter les déductions répétitives ;
- Répéter le processus jusqu'à ce qu'aucune nouvelle hypothèse ne soit produite ;
- Actualiser les résultats lorsque de nouveaux faits, notamment des résultats d'examens, sont ajoutés.

## 3. Stratégie d'inférence

Le moteur utilise le **chaînage avant (Forward Chaining)**.

Cette stratégie consiste à partir des faits initialement disponibles pour rechercher les règles dont les conditions sont satisfaites.

Lorsqu'une règle est déclenchée, sa conclusion est ajoutée à l'ensemble des faits ou des hypothèses déduites.

Le processus se poursuit jusqu'à ce qu'aucune nouvelle conclusion ne puisse être obtenue.

### Exemple de fonctionnement

**Faits reçus :**
- Fièvre ;
- Céphalées ;
- Douleurs musculaires.

**Raisonnement :**
1. Le moteur reçoit les faits.
2. Il recherche les règles dont les antécédents correspondent aux faits reçus.
3. Il déclenche les règles satisfaites.
4. Il ajoute les conclusions obtenues.
5. Il poursuit le raisonnement jusqu'à stabilisation.

**Résultat :**

Le moteur produit les hypothèses correspondant aux règles effectivement déclenchées dans les bases de connaissances.

*Cet exemple illustre le mécanisme général ; les hypothèses réelles dépendent des règles présentes dans les fichiers chargés.*

## 4. Architecture du module

Organisation proposée :

```text
Groupe5_Moteur_Inference/
│
├── README.md
│
├── moteur/
│   ├── moteur.pl
│   ├── gestion_faits.pl
│   └── gestion_resultats.pl
│
├── tests/
│   ├── tests_moteur.pl
│   └── cas_fictifs.pl
│
└── connaissances/
    ├── maladies_febriles.pl
    ├── maladies_respiratoires.pl
    └── maladies_digestives.pl
```

**Rôle des composants :**

- `moteur.pl` : applique les règles et réalise le chaînage avant.
- `gestion_faits.pl` : gère les faits initiaux et les faits déduits.
- `gestion_resultats.pl` : organise les hypothèses produites et leur actualisation.
- `tests_moteur.pl` : vérifie le fonctionnement du moteur.
- `cas_fictifs.pl` : contient les données utilisées pour les tests.
- `connaissances/` : regroupe les bases de connaissances fournies par les groupes responsables.

## 5. Fonctionnement général

Le traitement suit les étapes suivantes :

1. Réception des faits.
2. Chargement des bases de connaissances disponibles.
3. Analyse des antécédents des règles.
4. Déclenchement des règles satisfaites.
5. Production de nouvelles conclusions.
6. Mise à jour de l'ensemble des faits.
7. Répétition du processus jusqu'à stabilisation.
8. Restitution des hypothèses obtenues.

## 6. Technologies utilisées

- **SWI-Prolog** : langage et environnement de programmation logique.
- **Prolog** : représentation des faits, des règles et des mécanismes d'inférence.
- **Git et GitHub** : gestion des versions et collaboration.

## 7. Tests

Le moteur doit être testé avec différents ensembles de faits fictifs afin de vérifier :

- Le déclenchement correct des règles ;
- La production des hypothèses attendues ;
- L'absence de déductions en double ;
- Le comportement lorsque les faits sont insuffisants ;
- La prise en compte de nouveaux résultats d'examens ;
- La compatibilité avec les différentes bases de connaissances.

## 8. Limites et précautions

Ce système est un prototype pédagogique destiné à illustrer le fonctionnement d'un système expert.

Il ne remplace pas une consultation médicale et ne constitue pas un outil de diagnostic médical réel.

Les hypothèses produites dépendent des faits reçus et des règles disponibles. Les examens complémentaires éventuellement suggérés ne constituent pas des prescriptions médicales.

## 9. État du développement

Le développement porte sur la réalisation d'un moteur d'inférence générique utilisant le chaînage avant.

Les différentes bases de connaissances doivent respecter une structure commune afin de permettre leur exploitation par le moteur.

L'intégration complète et les tests de compatibilité seront réalisés progressivement avec les autres groupes.
