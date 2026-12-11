%% ============================================================================
%% connaissances/maladies_respiratoires.pl
%% Base de connaissances : affections respiratoires — GROUPE 3
%% Projet : système expert d'aide au diagnostic médical (outil pédagogique)
%% ============================================================================
%%
%% Prédicat fourni : regle/5
%%
%%   regle(IdRegle, Hypothese, Antecedents, Score, Source).
%%
%%   IdRegle      Atome unique, préfixe du groupe : gr3_regle_001,
%%                gr3_regle_002...
%%   Hypothese    Atome stable (minuscules, sans accents).
%%   Antecedents  Liste d'atomes : faits nécessaires pour déclencher la règle.
%%   Score        Nombre entre 0 et 1 (PAS une probabilité clinique).
%%   Source       Référence précise et vérifiable (atome), jamais vide.
%%
%% Dépendances : aucune (fichier de faits uniquement).
%% ============================================================================
%%
%% Outil pédagogique uniquement : les règles ci-dessous ne constituent pas
%% un avis médical et les scores ne sont pas des probabilités cliniques.
%% ============================================================================
 
:- encoding(utf8).

% Ces directives permettent de partager regle/5 avec les autres bases.
:- multifile regle/5.
:- discontiguous regle/5.

% ----------------------------------------------------------------------------
% BRONCHITE AIGUË
% ----------------------------------------------------------------------------
% Source : MSF, Guide médical, « Bronchite aiguë ».
% https://medicalguidelines.msf.org/fr/viewport/CG/francais/bronchite-aigue-16689512.html
regle(gr3_regle_001,
      bronchite_aigue,
      [toux, expectoration],
      0.50,
      msf_bronchite_aigue).

% ----------------------------------------------------------------------------
% ASTHME
% ----------------------------------------------------------------------------
% Source : GINA, Global Initiative for Asthma, rapports et rapport mondial
% sur l'asthme.
% https://ginasthma.org/gina-reports/
regle(gr3_regle_002,
      asthme,
      [difficulte_respiratoire, sifflements],
      0.60,
      gina_asthme).

% ----------------------------------------------------------------------------
% PNEUMONIE
% ----------------------------------------------------------------------------
% Source : Société de Pneumologie de Langue Française,
% « Infections broncho-pulmonaires communautaires de l'adulte »,
% recommandation/ouvrage éducatif Item 154.
% https://cep.splf.fr/wp-content/uploads/2023/07/ITEM_154_INFECTIONS_RESPIRATOIRES_2023.pdf
regle(gr3_regle_003,
      pneumonie,
      [toux, fievre, difficulte_respiratoire],
      0.85,
      splf_pneumonie_communautaire).

regle(gr3_regle_004,
      pneumonie,
      [toux, fievre, douleur_thoracique],
      0.80,
      splf_pneumonie_communautaire).

% ----------------------------------------------------------------------------
% EXACERBATION DE BPCO
% ----------------------------------------------------------------------------
% Source : INESSS, guide sur la prise en charge de l'exacerbation aiguë
% de la maladie pulmonaire obstructive chronique.
% https://www.inesss.qc.ca/
regle(gr3_regle_005,
      bpco_exacerbation,
      [difficulte_respiratoire, expectoration],
      0.75,
      inesss_bpco_exacerbation).

% ----------------------------------------------------------------------------
% GRIPPE
% ----------------------------------------------------------------------------
% Source : Organisation mondiale de la Santé,
% prévention et lutte contre les maladies respiratoires aiguës.
% https://www.who.int/fr/publications/i/item/WHO-CDS-EPR-2007-6
regle(gr3_regle_006,
      grippe,
      [debut_brutal, fievre, toux_seche, fatigue],
      0.80,
      oms_grippe).

regle(gr3_regle_007,
      grippe,
      [debut_brutal, fievre, douleurs_musculaires],
      0.75,
      oms_grippe).
% ---------------------------------------------------------------------------
% BRONCHITE AIGUË  (MedlinePlus ; Manuel MSD)
% Symptômes types : toux avec mucus, gêne thoracique, fatigue, fièvre
% modérée ; fait suite à un rhume ou à un syndrome grippal.
% ---------------------------------------------------------------------------
regle(gr3_regle_009, bronchite_aigue,
      [toux, expectoration, fatigue],
      0.45, medlineplus_bronchite_aigue).

regle(gr3_regle_010, bronchite_aigue,
      [toux, expectoration, oppression_thoracique, fievre],
      0.50, medlineplus_bronchite_aigue).

% ---------------------------------------------------------------------------
% TUBERCULOSE PULMONAIRE  (OMS fiche TB ; CDC ; MSF)
% Symptômes types : toux prolongée, douleur thoracique, fatigue, perte de
% poids, fièvre, sueurs nocturnes, parfois crachats sanglants.
% ---------------------------------------------------------------------------
regle(gr3_regle_011, tuberculose_pulmonaire,
      [toux_persistante, perte_poids, sueurs_nocturnes],
      0.60, oms_tuberculose).

regle(gr3_regle_012, tuberculose_pulmonaire,
      [toux_persistante, crachats_sanglants],
      0.50, cdc_tb_symptomes).

regle(gr3_regle_013, tuberculose_pulmonaire,
      [toux_persistante, fievre, sueurs_nocturnes, perte_poids, fatigue],
      0.75, oms_tuberculose).

% ---------------------------------------------------------------------------
% RHUME  (MedlinePlus ; Mayo Clinic)
% Symptômes types : nez qui coule ou bouché, éternuements, mal de gorge,
% toux ; fièvre absente ou légère.
% ---------------------------------------------------------------------------
regle(gr3_regle_014, rhume,
      [ecoulement_nasal, nez_bouche, eternuements],
      0.60, medlineplus_rhume).

regle(gr3_regle_015, rhume,
      [ecoulement_nasal, mal_de_gorge, toux],
      0.55, mayo_rhume).
