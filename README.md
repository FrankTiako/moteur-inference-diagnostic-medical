# Groupe 5 – Moteur d'inférence

Le moteur utilise un chaînage avant, car le raisonnement part des symptômes observés pour déduire l'ensemble des maladies compatibles, ce qui correspond à un flux de saisie unique sans dialogue avec l'utilisateur.

## 1. Présentation du projet

# Moteur d'inférence : système expert d'aide au diagnostic médical (Groupe 5)

Ce dépôt contient le moteur d'inférence du projet de système expert médical, écrit en
SWI-Prolog. Il reçoit une liste de faits (symptômes), interroge les bases de connaissances
des groupes 2, 3 et 4, et renvoie des hypothèses classées par score.

**Outil pédagogique uniquement.** Les scores ne sont pas des probabilités cliniques et le
moteur ne remplace pas un avis médical.

## Place dans le projet

Le moteur correspond au fichier `moteur_inference.pl` de l'arborescence commune définie
par le Groupe 1 :

```
Projet_Diagnostic/
├── main.pl                        (G1, G6)
├── interface_web.pl               (G1, G6)
├── moteur_inference.pl            (G5)  <- ce dépôt
├── connaissances/
│   ├── maladies_febriles.pl       (G2)
│   ├── maladies_respiratoires.pl  (G3)
│   └── maladies_digestives.pl     (G4)
└── web/                           (G6)
```

Le moteur ne gère ni les routes HTTP ni l'affichage : il fournit `diagnostic/2` à
`interface_web.pl`. Il ne rédige pas non plus les connaissances médicales, qui viennent des
trois bases.

## Utilisation

Prérequis : SWI-Prolog. Depuis la racine du projet :

```
swipl moteur_inference.pl
```

Exemples :

```prolog
?- diagnostic([fievre, frissons, cephalees, sueurs], H).
?- diagnostic([], H).          % H = []
?- verifier_bases.
```

Si un fichier de `connaissances/` est absent, le chargement affiche `Base absente : ...`
et continue avec les autres bases.

## Prédicats exportés

| Prédicat | Rôle |
|---|---|
| `diagnostic(+Faits, -Hypotheses)` | raisonnement à partir des faits |
| `verifier_bases/0` | contrôle de conformité des règles chargées |

`expliquer/3` (Groupe 7) et `evaluer_gravite/4` (Groupe 8) sont prévus par l'architecture
commune. Ils seront ajoutés au fichier par ces groupes et exportés à ce moment-là.

### `diagnostic(+Faits, -Hypotheses)`

- `Faits` : liste d'atomes en minuscules, sans accents, avec `_` (ex. `[fievre, toux]`).
- `Hypotheses` : liste de dicts triée par score décroissant :

```prolog
_{ maladie: paludisme,
   score: 0.8,
   regles: [gr2_regle_001],
   faits_utilises: [cephalees, fievre, frissons, sueurs],
   sources: ['...'] }
```

Cas limites : une liste vide ou des faits qui ne correspondent à aucune règle donnent `[]`.
Les faits qui ne respectent pas la convention de nommage sont ignorés.

## Fonctionnement

`diagnostic/2` enchaîne quatre étapes :

1. **Préparation des faits** (`preparer_faits/2`) : les faits non conformes sont retirés,
   les doublons supprimés.
2. **Sélection des règles** (`selectionner_regles/2`) : on garde les règles valides dont
   tous les antécédents sont dans les faits. Une règle est valide si son identifiant et son
   hypothèse sont des atomes, ses antécédents une liste non vide de faits conformes, et son
   score un nombre entre 0 et 1.
3. **Regroupement** (`regrouper_par_hypothese/2`) : les règles activées pour une même
   maladie sont fusionnées (identifiants, scores, faits, sources).
4. **Score et tri** (`calculer_et_trier/2`) : le score d'une maladie est le maximum des
   scores de ses règles activées. Le tri est décroissant ; en cas d'égalité, le nombre de
   règles activées puis le nom de la maladie départagent.

Le calcul du score est isolé dans `calculer_score_max/2`. Si le Groupe 8 valide une autre
méthode de combinaison, c'est le seul prédicat à remplacer.

## Conventions

Format commun des règles dans les trois bases :

```prolog
regle(IdRegle, Hypothese, Antecedents, Score, Source).
```

| Champ | Convention |
|---|---|
| `IdRegle` | atome unique, avec le préfixe du groupe (`gr2_regle_001`) |
| `Hypothese` | atome stable, connu de l'interface |
| `Antecedents` | liste d'atomes, tous nécessaires pour déclencher la règle |
| `Score` | nombre entre 0 et 1 |
| `Source` | référence vérifiable |

Chaque base doit déclarer `:- multifile regle/5.` et `:- discontiguous regle/5.` pour que
les trois fichiers puissent cohabiter.

## Vérification des bases

`verifier_bases/0` affiche les problèmes des règles chargées : identifiants en double,
antécédents vides, faits qui ne respectent pas la convention, scores hors de `[0, 1]`.

## Points ouverts

- **Base du Groupe 2** : des identifiants en double (`gr2_cov_01`, `gr2_rou_02`, etc.) et
  une quarantaine de règles à score `0.0`, qui sont des recommandations d'examens. Leurs
  antécédents ne peuvent pas être produits par le formulaire, donc elles ne se déclenchent
  jamais. À décider avec le groupe.
- **Noms non harmonisés** entre bases : `pneumonie` et `pneumonie_communautaire`,
  `cephalees` et `maux_de_tete`.
- **Base du Groupe 4** (`maladies_digestives.pl`) : fichier absent pour l'instant.
- **Format de sortie** de `diagnostic/2` : à valider avec les groupes 1, 6, 7 et 8.
- **Module** : `regle/5` est déclarée dans le module `moteur_inference`. Les groupes qui
  l'appellent depuis un autre fichier doivent utiliser `moteur_inference:regle(...)`, ou
  on retire la déclaration du module si le Groupe 1 préfère un fichier sans module.

## Équipe (Groupe 5)

| Rôle | Tâches |
|---|---|
| A : chargement et contrats | squelette, chargement et conformité des bases |
| B : filtrage et inférence | normalisation des faits, sélection des règles |
| C : agrégation et tri | regroupement, score agrégé, tri |
| D : tests et coordination | jeu de tests, signatures, documentation |

