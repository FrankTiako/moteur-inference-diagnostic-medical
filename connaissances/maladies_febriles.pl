:- encoding(utf8).

% MODULE DE CONNAISSANCES : MALADIES FÉBRILES (GROUPE 2)
% Fichier : connaissances/maladies_febriles.pl

% Prototype pédagogique : ne remplace pas un avis médical. Les règles doivent
% être validées par un professionnel de santé avant tout usage réel.


% SECTION 1 : RÈGLES DIAGNOSTIQUES

% Format : regle(IdRegle, Hypothese, Antecedents, Score, Source).
%
% Explications des arguments :
%  - IdRegle     : Identifiant unique commençant par gr2_ (ex: gr2_regle_001)
%  - Hypothese   : Atome de la maladie en minuscules (ex: paludisme)
%  - Antecedents : Liste des symptômes [symptome_1, symptome_2, ...]
%  - Score       : Facteur de certitude entre 0.0 et 1.0
%  - Source      : Référence médicale entre simples quotes '...'

% Les scores sont des poids heuristiques (score sur 5 du dossier, divisé par 5).
% Ce ne sont pas des probabilités médicales.
% La mention URGENCE signale une orientation médicale urgente.


% --- Paludisme ----------------------------------------------------------------

% PAL-01
regle(gr2_regle_001, paludisme,
      [fievre, frissons, cephalees, sueurs],
      0.8, 'OMS - Fiche paludisme : https://www.who.int/news-room/fact-sheets/detail/malaria').

% PAL-02
regle(gr2_regle_002, paludisme,
      [fievre, fatigue_intense, douleurs_musculaires, nausees],
      0.6, 'OMS - Fiche paludisme : https://www.who.int/news-room/fact-sheets/detail/malaria').

% PAL-03 : paludisme grave suspecté (URGENCE)
regle(gr2_regle_003, paludisme,
      [fievre, vomissements, troubles_conscience],
      1.0, 'OMS - Directives paludisme : https://www.who.int/teams/global-malaria-programme/guidelines-for-malaria').

% PAL-04 : paludisme avec anémie possible
regle(gr2_regle_004, paludisme,
      [fievre, paleur, fatigue_intense, essoufflement],
      0.8, 'OMS - Directives paludisme : https://www.who.int/teams/global-malaria-programme/guidelines-for-malaria').

% --- Dengue -------------------------------------------------------------------

% DEN-01
regle(gr2_regle_005, dengue,
      [fievre_elevee, cephalees_intenses, douleurs_retro_orbitaires, douleurs_musculaires],
      1.0, 'OMS - Fiche dengue : https://www.who.int/news-room/fact-sheets/detail/dengue-and-severe-dengue').

% DEN-02
regle(gr2_regle_006, dengue,
      [fievre, eruption_cutanee, douleurs_articulaires, nausees],
      0.8, 'OMS - Fiche dengue : https://www.who.int/news-room/fact-sheets/detail/dengue-and-severe-dengue').

% DEN-03 : dengue sévère suspectée (URGENCE)
regle(gr2_regle_007, dengue,
      [fievre, douleurs_abdominales_intenses, vomissements_persistants, saignements],
      1.0, 'OMS - Fiche dengue : https://www.who.int/news-room/fact-sheets/detail/dengue-and-severe-dengue').

% DEN-04 : renforce l hypothèse (résultats de NFS)
regle(gr2_regle_008, dengue,
      [fievre, fatigue_intense, leucopenie, thrombopenie],
      0.8, 'CDC - Dengue, guide de diagnostic : https://www.cdc.gov/dengue/hcp/diagnosis-testing/index.html').

% --- Fièvre typhoïde ----------------------------------------------------------

% TYP-01
regle(gr2_regle_009, fievre_typhoide,
      [fievre_prolongee, cephalees, fatigue, perte_appetit],
      0.8, 'OMS - Fiche typhoïde : https://www.who.int/news-room/fact-sheets/detail/typhoid').

% TYP-02
regle(gr2_regle_010, fievre_typhoide,
      [fievre, douleurs_abdominales, constipation, nausees],
      0.8, 'OMS - Fiche typhoïde : https://www.who.int/news-room/fact-sheets/detail/typhoid').

% TYP-03
regle(gr2_regle_011, fievre_typhoide,
      [fievre_prolongee, diarrhee, vomissements, douleurs_abdominales],
      0.6, 'OMS - Fiche typhoïde : https://www.who.int/news-room/fact-sheets/detail/typhoid').

% TYP-04
regle(gr2_regle_012, fievre_typhoide,
      [fievre, eruption_cutanee, fatigue, douleurs_abdominales],
      0.6, 'CDC - Typhoïde, guide clinique : https://www.cdc.gov/typhoid-fever/hcp/clinical-guidance/index.html').

% --- Fièvre jaune -------------------------------------------------------------

% JAU-01
regle(gr2_regle_013, fievre_jaune,
      [fievre, cephalees, douleurs_musculaires, frissons],
      0.6, 'OMS - Fiche fièvre jaune : https://www.who.int/news-room/fact-sheets/detail/yellow-fever').

% JAU-02 : atteinte hépatique possible (URGENCE)
regle(gr2_regle_014, fievre_jaune,
      [fievre, jaunisse, urines_foncees, douleurs_abdominales],
      1.0, 'OMS - Fiche fièvre jaune : https://www.who.int/news-room/fact-sheets/detail/yellow-fever').

% JAU-03 : fièvre jaune sévère suspectée (URGENCE)
regle(gr2_regle_015, fievre_jaune,
      [fievre, vomissements, saignements, faiblesse_intense],
      1.0, 'OMS - Fiche fièvre jaune : https://www.who.int/news-room/fact-sheets/detail/yellow-fever').

% JAU-04
regle(gr2_regle_016, fievre_jaune,
      [fievre, nausees, perte_appetit, douleurs_dorsales],
      0.6, 'OMS - Fiche fièvre jaune : https://www.who.int/news-room/fact-sheets/detail/yellow-fever').

% --- Méningite ----------------------------------------------------------------

% MEN-01 : forte suspicion (URGENCE)
regle(gr2_regle_017, meningite,
      [fievre, cephalees_intenses, raideur_nuque, vomissements],
      1.0, 'OMS - Fiche méningite : https://www.who.int/news-room/fact-sheets/detail/meningitis').

% MEN-02 (URGENCE)
regle(gr2_regle_018, meningite,
      [fievre, raideur_nuque, photophobie, cephalees],
      1.0, 'OMS - Fiche méningite : https://www.who.int/news-room/fact-sheets/detail/meningitis').

% MEN-03 : atteinte neurologique possible (URGENCE)
regle(gr2_regle_019, meningite,
      [fievre, confusion, somnolence, cephalees],
      1.0, 'OMS - Recommandations méningite : https://www.who.int/publications/i/item/9789240108042').

% MEN-04 : méningite sévère suspectée (URGENCE)
regle(gr2_regle_020, meningite,
      [fievre, convulsions, raideur_nuque, vomissements],
      1.0, 'OMS - Recommandations méningite : https://www.who.int/publications/i/item/9789240108042').

% SECTION 2 : EXAMENS DE CONFIRMATION

% Format : examen_confirmation(Hypothese, Examen, Source).
%
% Explications des arguments :
%  - Hypothese : Atome de la maladie retenue
%  - Examen    : Atome de l'examen qui confirme la maladie
%  - Source    : Référence médicale entre simples quotes '...'
% ------------------------------------------------------------------------------
% Un résultat positif n exclut pas une co-infection.
% ------------------------------------------------------------------------------

examen_confirmation(paludisme, tdr_paludisme,
    'CDC - Diagnostic du paludisme : https://www.cdc.gov/malaria/hcp/clinical-guidance/evaluation-and-diagnosis.html').
examen_confirmation(paludisme, goutte_epaisse,
    'CDC - Diagnostic du paludisme : https://www.cdc.gov/malaria/hcp/clinical-guidance/evaluation-and-diagnosis.html').
examen_confirmation(paludisme, frottis_sanguin,
    'CDC - Diagnostic du paludisme : https://www.cdc.gov/malaria/hcp/clinical-guidance/evaluation-and-diagnosis.html').

examen_confirmation(dengue, test_ns1,
    'CDC - Dengue, diagnostic : https://www.cdc.gov/Dengue/healthcare-providers/diagnosis.html').
examen_confirmation(dengue, rt_pcr_dengue,
    'CDC - Dengue, diagnostic : https://www.cdc.gov/Dengue/healthcare-providers/diagnosis.html').

examen_confirmation(fievre_typhoide, hemoculture,
    'CDC - Typhoïde, guide clinique : https://www.cdc.gov/typhoid-fever/hcp/clinical-guidance/index.html').
% Coproculture : à interpréter avec prudence (porteurs chroniques possibles).
examen_confirmation(fievre_typhoide, coproculture,
    'CDC - Typhoïde, guide clinique : https://www.cdc.gov/typhoid-fever/hcp/clinical-guidance/index.html').

% RT-PCR : tenir compte d une vaccination récente contre la fièvre jaune.
examen_confirmation(fievre_jaune, rt_pcr_fievre_jaune,
    'CDC - Fièvre jaune, définition de cas : https://ndc.services.cdc.gov/case-definitions/yellow-fever-2019').

examen_confirmation(meningite, culture_lcr,
    'OMS - Recommandations méningite : https://www.ncbi.nlm.nih.gov/books/NBK614846/').
examen_confirmation(meningite, pcr_lcr,
    'OMS - Recommandations méningite : https://www.ncbi.nlm.nih.gov/books/NBK614846/').
examen_confirmation(meningite, coloration_gram,
    'OMS - Recommandations méningite : https://www.ncbi.nlm.nih.gov/books/NBK614846/').


% SECTION 3 : EXAMENS D'EXCLUSION

% Format : examen_exclusion(Hypothese, Examen, Source).
%
% Explications des arguments :
%  - Hypothese : Atome de la maladie retenue
%  - Examen    : Atome de l'examen qui écarte la maladie (si négatif)
%  - Source    : Référence médicale entre simples quotes '...'
% ------------------------------------------------------------------------------
% On ne déclare ici que les résultats négatifs qui permettent réellement
% d écarter la maladie. Un TDR, un NS1 ou une RT-PCR négatifs ne suffisent pas.
% ------------------------------------------------------------------------------

% Trois examens microscopiques négatifs, espacés de 12 à 24 heures.
examen_exclusion(paludisme, goutte_epaisse_repetee,
    'CDC - Tests du paludisme : https://www.cdc.gov/malaria/hcp/diagnosis-testing').

% IgM négatives sur un prélèvement fait plus de 7 jours après le début.
examen_exclusion(dengue, serologie_igm_tardive,
    'CDC - Sérologie de la dengue : https://www.cdc.gov/dengue/hcp/diagnosis-testing/serologic-tests-for-dengue-virus.html').

% Fièvre typhoïde : aucun examen d exclusion fiable (une hémoculture négative
% ne l écarte pas).
% Fièvre jaune : une RT-PCR négative ne l écarte pas ; sérologie à discuter
% avec un professionnel de santé.
% Méningite : un LCR normal est possible si la ponction est très précoce ;
% elle ne doit donc pas être écartée automatiquement.
% =========================================================
% GROUPE 2 - BASE DE CONNAISSANCES : MALADIES FEBRILES
% 20 regles SI... ALORS issues du dossier de recherche
% Fichier : connaissances/maladies_febriles.pl
%
% Format impose par le README :
% regle(IdRegle, Hypothese, Antecedents, Score, Source).
%
% IMPORTANT :
% Le dossier source ne donne pas de scores numeriques valides.
% 0.0 est un emplacement provisoire a faire valider.
% Les commentaires ALORS conservent l'orientation de chaque regle.
% =========================================================
 
 % 1. COVID-19
 
% COV-01
% SI fievre OU frissons ET toux OU mal de gorge
% ET exposition recente a un cas respiratoire
% ALORS envisager la COVID-19 et proposer un test virologique selon le contexte.
regle(gr2_cov_01, covid_19,
      [fievre_ou_frissons,
       toux_ou_mal_gorge,
       exposition_recente_cas_respiratoire],
      0.0,
      'OMS [S1] - Symptomes frequents et confirmation par test virologique').
 
% COV-02
% SI suspicion de COVID-19 ET besoin de confirmation diagnostique
% ALORS privilegier une NAAT/RT-PCR sur prelevement respiratoire si disponible.
regle(gr2_cov_02, covid_19,
      [suspicion_covid_19,
       besoin_confirmation_diagnostique],
      0.0,
      'OMS [S2] - NAAT, dont RT-PCR, recommandee pour les cas suspects').
 
% COV-03
% SI test antigenique negatif MAIS symptomes persistants ou forte suspicion clinique
% ALORS ne pas exclure automatiquement la COVID-19 ; envisager une NAAT
% ou un nouveau test selon les recommandations locales.
regle(gr2_cov_03, covid_19,
      [test_antigenique_negatif,
       symptomes_persistants_ou_forte_suspicion_clinique],
      0.0,
      'OMS [S2] - Tests antigeniques et NAAT ; interpretation selon le contexte').
 
% COV-04
% SI suspicion de COVID-19 ET dyspnee au repos OU confusion
% OU somnolence inhabituelle
% ALORS declencher une alerte de gravite et recommander une evaluation urgente.
regle(gr2_cov_04, covid_19,
      [suspicion_covid_19,
       dyspnee_au_repos_ou_confusion_ou_somnolence_inhabituelle],
      0.0,
      'OMS [S1] - Dyspnee et alteration de conscience : signes d attention urgente').
 
 

% 2. ROUGEOLE
 
% ROU-01
% SI fievre elevee ET toux ET ecoulement nasal ET conjonctivite
% ET eruption debutant au visage
% ALORS suspecter la rougeole et declencher les precautions de transmission
% avec evaluation medicale.
regle(gr2_rou_01, rougeole,
      [fievre_elevee,
       toux,
       ecoulement_nasal,
       conjonctivite,
       eruption_debutant_au_visage],
      0.0,
      'OMS [S3] - Tableau clinique et propagation descendante de l eruption').
 
% ROU-02
% SI suspicion clinique de rougeole
% ALORS demander une RT-PCR respiratoire et une serologie IgM
% selon le protocole de sante publique.
regle(gr2_rou_02, rougeole,
      [suspicion_clinique_rougeole],
      0.0,
      'CDC [S4, S5] - Confirmation par IgM serique et RT-PCR respiratoire').
 
% ROU-03
% SI suspicion de rougeole ET prelevement IgM dans les 72 premieres heures
% apres le debut de l eruption avec resultat negatif
% ALORS signaler que le resultat peut etre trop precoce et discuter
% un prelevement repete avec le laboratoire/sante publique.
regle(gr2_rou_03, rougeole,
      [suspicion_rougeole,
       igm_negative_dans_les_72_premieres_heures_apres_eruption],
      0.0,
      'CDC [S5] - IgM parfois faussement negative durant les premieres 72 heures').
 
% ROU-04
% SI suspicion de rougeole ET dyspnee OU signes neurologiques
% OU deshydratation importante
% ALORS signaler une complication possible et recommander une prise en charge urgente.
regle(gr2_rou_04, rougeole,
      [suspicion_rougeole,
       dyspnee_ou_signes_neurologiques_ou_deshydratation_importante],
      0.0,
      'OMS [S3] - Pneumonie, encephalite et diarrhee severe parmi les complications').
 
 
% 3. PNEUMONIE COMMUNAUTAIRE
 
% PNE-01
% SI fievre ET toux ET dyspnee OU douleur thoracique pleurale
% ALORS envisager une pneumonie et recommander une evaluation clinique
% avec imagerie thoracique si indiquee.
regle(gr2_pne_01, pneumonie_communautaire,
      [fievre,
       toux,
       dyspnee_ou_douleur_thoracique_pleurale],
      0.0,
      'NICE [S6] - Signes cliniques et evaluation de la pneumonie communautaire').
 
% PNE-02
% SI suspicion de pneumonie communautaire ET besoin de confirmer
% une atteinte pulmonaire
% ALORS proposer une radiographie thoracique selon le contexte clinique.
regle(gr2_pne_02, pneumonie_communautaire,
      [suspicion_pneumonie_communautaire,
       besoin_confirmation_atteinte_pulmonaire],
      0.0,
      'IDSA/ATS [S7] - Imagerie necessaire pour confirmer le diagnostic dans leur cadre').
 
% PNE-03
% SI suspicion de pneumonie ET saturation en oxygene basse OU detresse respiratoire
% ALORS signaler une gravite respiratoire et recommander une evaluation urgente.
regle(gr2_pne_03, pneumonie_communautaire,
      [suspicion_pneumonie,
       saturation_oxygene_basse_ou_detresse_respiratoire],
      0.0,
      'IDSA/ATS [S7] - Oxymetrie recommandee pour reperer l hypoxemie').
 
% PNE-04
% SI pneumonie communautaire de severite moderee/elevee OU suspicion de sepsis
% ALORS envisager hemocultures et/ou culture d expectorations
% selon les indications cliniques.
regle(gr2_pne_04, pneumonie_communautaire,
      [severite_moderee_ou_elevee_ou_suspicion_sepsis],
      0.0,
      'NICE [S6] - Examens microbiologiques cibles selon severite et indications').
 
 
% 4. MONONUCLEOSE INFECTIEUSE
 
% MON-01
% SI fievre ET pharyngite importante ET adenopathies cervicales
% ET fatigue marquee
% ALORS envisager une mononucleose infectieuse parmi les hypotheses.
regle(gr2_mon_01, mononucleose_infectieuse,
      [fievre,
       pharyngite_importante,
       adenopathies_cervicales,
       fatigue_marquee],
      0.0,
      'CDC [S8] - Tableau clinique frequent de la mononucleose').
 
% MON-02
% SI presentation atypique OU necessite de distinguer infection EBV recente et ancienne
% ALORS envisager une serologie specifique VCA IgM/VCA IgG/EBNA.
regle(gr2_mon_02, mononucleose_infectieuse,
      [presentation_atypique_ou_differenciation_ebv_recent_ancien],
      0.0,
      'CDC [S9] - Les anticorps EBV distinguent infection recente et passee').
 
% MON-03
% SI suspicion de mononucleose ET NFS realisee
% ALORS rechercher une lymphocytose et des lymphocytes atypiques comme elements
% d appui, sans les considerer comme preuve isolee.
regle(gr2_mon_03, mononucleose_infectieuse,
      [suspicion_mononucleose,
       nfs_realisee],
      0.0,
      'CDC [S8] - Anomalies hematologiques possibles').
 
% MON-04
% SI mononucleose suspectee ou confirmee ET douleur abdominale intense
% ou traumatisme abdominal
% ALORS signaler une possible complication splenique et recommander
% une evaluation urgente.
regle(gr2_mon_04, mononucleose_infectieuse,
      [mononucleose_suspectee_ou_confirmee,
       douleur_abdominale_intense_ou_traumatisme_abdominal],
      0.0,
      'CDC [S8] - Splenomegalie et risque de rupture de la rate').
 
 
% 5. PYELONEPHRITE AIGUE
 
% PYE-01
% SI fievre ET douleur lombaire/flanc ET frissons OU nausees/vomissements
% ALORS envisager une pyelonephrite et realiser une evaluation urinaire.
regle(gr2_pye_01, pyelonephrite_aigue,
      [fievre,
       douleur_lombaire_ou_flanc,
       frissons_ou_nausees_ou_vomissements],
      0.0,
      'EAU [S10] - Tableau clinique evocateur avec fievre, frissons et douleur du flanc').
 
% PYE-02
% SI suspicion de pyelonephrite
% ALORS demander une analyse d urines et une culture d urine avec antibiogramme.
regle(gr2_pye_02, pyelonephrite_aigue,
      [suspicion_pyelonephrite],
      0.0,
      'EAU [S10] et NICE [S11] - Analyse et culture urinaire recommandees').
 
% PYE-03
% SI suspicion de pyelonephrite ET antecedent de calculs OU suspicion
% d obstruction OU fonction renale alteree
% ALORS envisager une imagerie des voies urinaires pour rechercher
% un obstacle ou une complication.
regle(gr2_pye_03, pyelonephrite_aigue,
      [suspicion_pyelonephrite,
       antecedent_calculs_ou_suspicion_obstruction_ou_fonction_renale_alteree],
      0.0,
      'EAU [S10] - Echographie selon facteurs de risque et imagerie selon evolution').
 
% PYE-04
% SI pyelonephrite suspectee ET signes de sepsis OU grossesse
% OU deshydratation importante
% ALORS signaler un risque accru et recommander une evaluation medicale rapide/specialisee.
regle(gr2_pye_04, pyelonephrite_aigue,
      [pyelonephrite_suspectee,
       signes_sepsis_ou_grossesse_ou_deshydratation_importante],
      0.0,
      'NICE [S11, S12] - Orientation si maladie grave, grossesse ou incapacite a s hydrater').
 
% FIN DES 20 REGLES SI... ALORS 

% EXAMENS COMPLEMENTAIRES : CONFIRMATION ET EXCLUSION
% Groupe 2 - Maladies febriles
%
% Formats indiques dans le README :
% examen_confirmation(Hypothese, Examen, Source).
% examen_exclusion(Hypothese, Examen, Source).
%
% Les examens d'exclusion ci-dessous encodent les limites
% d'interpretation du dossier. Un resultat negatif ne suffit
% pas toujours a exclure une maladie.
 

% 1. COVID-19

% Examen de confirmation : NAAT / RT-PCR sur prelevement respiratoire.
examen_confirmation(covid_19, naat_sars_cov2,
    'OMS [S2] - NAAT, dont RT-PCR, pour rechercher le SARS-CoV-2').
 
examen_confirmation(covid_19, rt_pcr_sars_cov2,
    'OMS [S2] - NAAT/RT-PCR sur prelevement respiratoire').
 
% Un test antigenique negatif n'exclut pas toujours l'infection.
% La NAAT peut etre discutee selon le contexte.
examen_exclusion(covid_19, test_antigenique_negatif,
    'OMS [S2] - Un resultat antigenique negatif ne suffit pas toujours a exclure l infection').
 
% L'imagerie evalue les atteintes pulmonaires, mais ne confirme
% pas seule l'infection virale.
examen_exclusion(covid_19, radiographie_thorax,
    'Dossier Groupe 2 - Imagerie non necessaire chez tous et ne confirmant pas seule la COVID-19').
 
% 2. ROUGEOLE
 
% Examens de confirmation : RT-PCR respiratoire et IgM serique.
examen_confirmation(rougeole, rt_pcr_rougeole,
    'CDC [S4, S5] - RT-PCR sur prelevement respiratoire').
 
examen_confirmation(rougeole, igm_rougeole,
    'CDC [S5] - Recherche des IgM specifiques de la rougeole').
 
% Une IgM negative tres tot apres le debut de l eruption
% ne permet pas d'ecarter la rougeole ; un prelevement ulterieur
% peut etre necessaire.
examen_exclusion(rougeole, igm_rougeole_precoce_negative,
    'CDC [S5] - IgM parfois negative si prelevement tres precoce apres l eruption').
 
% La radiographie recherche une complication pulmonaire,
% pas le virus de la rougeole lui-meme.
examen_exclusion(rougeole, radiographie_thorax,
    'Dossier Groupe 2 - La radiographie evalue une pneumonie, elle ne recherche pas le virus').
 
 
% 3. PNEUMONIE COMMUNAUTAIRE
 
% La radiographie thoracique recherche une atteinte pulmonaire.
examen_confirmation(pneumonie_communautaire, radiographie_thorax,
    'IDSA/ATS [S7] - Imagerie thoracique pour documenter une atteinte pulmonaire').
 
% Les cultures sont ciblees selon la severite et les indications.
examen_confirmation(pneumonie_communautaire, culture_crachats,
    'NICE [S6] - Culture des expectorations selon severite et indications').
 
examen_confirmation(pneumonie_communautaire, hemoculture,
    'NICE [S6] - Hemocultures selon severite et indications').
 
% Le dossier ne fournit pas de resultat negatif unique permettant
% d'exclure toutes les pneumonies. La radiographie est un examen
% d'evaluation diagnostique, a interpreter cliniquement.
examen_exclusion(pneumonie_communautaire, radiographie_thorax_sans_anomalie,
    'Dossier Groupe 2 et IDSA/ATS [S7] - A interpreter selon le contexte clinique ; aucun resultat negatif unique n est indique comme exclusion absolue').
 
 
% 4. MONONUCLEOSE INFECTIEUSE
 
% Examens d'appui et de confirmation : serologie EBV VCA/EBNA.
examen_confirmation(mononucleose_infectieuse, serologie_ebv_vca,
    'CDC [S9] - Serologie EBV VCA IgM/VCA IgG').
 
examen_confirmation(mononucleose_infectieuse, serologie_ebv_ebna,
    'CDC [S9] - Anticorps EBNA pour distinguer infection recente et ancienne').
 
% La NFS peut montrer une lymphocytose et des lymphocytes atypiques,
% mais ces resultats ne sont pas specifiques.
examen_exclusion(mononucleose_infectieuse, nfs_formule,
    'Dossier Groupe 2 et CDC [S8] - NFS evocatrice mais non specifique ; ne permet pas seule d exclure').
 
% Le dossier signale que le Monospot n'est pas recommande
% pour un usage general par le CDC.
examen_exclusion(mononucleose_infectieuse, monospot,
    'CDC [S9] - Monospot non recommande pour usage general ; ne pas l utiliser seul pour exclure').
 
 

% 5. PYELONEPHRITE AIGUE
 
% Examens principaux : analyse d'urines, culture et antibiogramme.
examen_confirmation(pyelonephrite_aigue, bandelette_urinaire,
    'EAU [S10] et NICE [S11] - Analyse urinaire dans le bilan').
 
examen_confirmation(pyelonephrite_aigue, ecbu,
    'EAU [S10] et NICE [S11] - Culture d urine recommandee').
 
examen_confirmation(pyelonephrite_aigue, antibiogramme,
    'EAU [S10] et NICE [S11] - Antibiogramme pour documenter la sensibilite bacterienne').
 
% Les examens d'imagerie recherchent surtout un obstacle ou une complication.
examen_confirmation(pyelonephrite_aigue, echographie_renale,
    'EAU [S10] - Imagerie selon facteurs de risque ou evolution').
 
% Le dossier ne dit pas qu'une bandelette ou une culture negative
% exclut a elle seule une pyelonephrite dans tous les contextes.
% Le resultat doit etre interprete par un professionnel.
examen_exclusion(pyelonephrite_aigue, bandelette_urinaire_negative,
    'Dossier Groupe 2 et EAU [S10] - Aucun resultat negatif unique n est indique comme exclusion absolue').
 
examen_exclusion(pyelonephrite_aigue, culture_urine_negative,
    'Dossier Groupe 2 - Culture a interpreter selon le prelevement, le contexte et les recommandations').
 
% FIN DES EXAMENS COMPLEMENTAIRES

% =========================================================
% GROUPE 2 - TROISIEME SELECTION : MALADIES FEBRILES
% Fichier : connaissances/maladies_febriles.pl
%
% Format du README :
% regle(IdRegle, Hypothese, Antecedents, Score, Source).
% examen_confirmation(Hypothese, Examen, Source).
% examen_exclusion(Hypothese, Examen, Source).
%
% Les scores 0.0 sont provisoires : le dossier de recherche
% ne fournit pas de score numerique valide pour ces 20 regles.
% Ils ne representent pas des probabilites medicales.
% =========================================================
 
 
% =========================================================
% 1. COVID-19
% =========================================================
 
% COV-01
% SI fievre ou frissons, toux ou mal de gorge et exposition recente
% ALORS envisager la COVID-19 et proposer un test virologique.
regle(gr2_cov_01, covid_19,
      [fievre_ou_frissons, toux_ou_mal_gorge, contact_respiratoire_recent],
      0.0,
      'OMS [S1] - Symptomes frequents et signes necessitant une consultation').
 
% COV-02
% SI COVID-19 suspectee et confirmation necessaire
% ALORS proposer une NAAT/RT-PCR sur prelevement respiratoire.
regle(gr2_cov_02, covid_19,
      [suspicion_covid_19, besoin_confirmation_diagnostique],
      0.0,
      'OMS [S2] - NAAT, dont RT-PCR, pour les cas suspects').
 
% COV-03
% SI test antigenique negatif mais symptomes persistants ou forte suspicion
% ALORS ne pas exclure automatiquement la COVID-19 et discuter une NAAT.
regle(gr2_cov_03, covid_19,
      [test_antigenique_negatif, symptomes_persistants_ou_forte_suspicion],
      0.0,
      'OMS [S2] - Interpretation des tests antigeniques et NAAT selon le contexte').
 
% COV-04
% SI COVID-19 suspectee et dyspnee au repos ou confusion ou somnolence inhabituelle
% ALORS declencher une alerte et recommander une evaluation urgente.
regle(gr2_cov_04, covid_19,
      [suspicion_covid_19, dyspnee_au_repos_ou_confusion_ou_somnolence_inhabituelle],
      0.0,
      'OMS [S1] - Signes necessitant une consultation urgente').
 
 
% =========================================================
% 2. ROUGEOLE
% =========================================================
 
% ROU-01
% SI fievre elevee, toux, coryza, conjonctivite et eruption cutanee
% ALORS suspecter la rougeole et appliquer les precautions de transmission.
regle(gr2_rou_01, rougeole,
      [fievre_elevee, toux, coryza, conjonctivite, eruption_descendante],
      0.0,
      'OMS [S3] - Symptomes, complications et prevention de la rougeole').
 
% ROU-02
% SI suspicion clinique de rougeole
% ALORS demander une RT-PCR respiratoire et une recherche des IgM selon le protocole.
regle(gr2_rou_02, rougeole,
      [suspicion_clinique_rougeole],
      0.0,
      'CDC [S4, S5] - Confirmation par RT-PCR et IgM').
 
% ROU-03
% SI IgM negative tres tot apres le debut de l'eruption
% ALORS signaler que le resultat peut etre trop precoce et discuter un nouveau prelevement.
regle(gr2_rou_03, rougeole,
      [suspicion_rougeole, igm_negative_dans_les_72_premieres_heures],
      0.0,
      'CDC [S5] - Limites temporelles de la recherche des IgM').
 
% ROU-04
% SI rougeole suspectee et dyspnee ou signes neurologiques ou deshydratation severe
% ALORS signaler une complication possible et recommander une prise en charge urgente.
regle(gr2_rou_04, rougeole,
      [suspicion_rougeole, dyspnee_ou_signes_neurologiques_ou_deshydratation_severe],
      0.0,
      'OMS [S3] - Complications possibles de la rougeole').
 
 
% =========================================================
% 3. PNEUMONIE COMMUNAUTAIRE
% =========================================================
 
% PNE-01
% SI fievre, toux et dyspnee ou douleur pleurale
% ALORS envisager une pneumonie communautaire et demander une evaluation clinique.
regle(gr2_pne_01, pneumonie_communautaire,
      [fievre, toux, dyspnee_ou_douleur_pleurale],
      0.0,
      'NICE [S6] - Diagnostic et prise en charge de la pneumonie').
 
% PNE-02
% SI pneumonie communautaire suspectee et confirmation d'une atteinte pulmonaire necessaire
% ALORS proposer une radiographie thoracique selon le contexte.
regle(gr2_pne_02, pneumonie_communautaire,
      [suspicion_pneumonie_communautaire, besoin_confirmation_atteinte_pulmonaire],
      0.0,
      'IDSA/ATS [S7] - Imagerie thoracique dans le diagnostic de pneumonie').
 
% PNE-03
% SI pneumonie suspectee et hypoxemie ou detresse respiratoire
% ALORS signaler une gravite respiratoire et recommander une evaluation urgente.
regle(gr2_pne_03, pneumonie_communautaire,
      [suspicion_pneumonie, hypoxemie_ou_detresse_respiratoire],
      0.0,
      'IDSA/ATS [S7] - Oxymetrie et evaluation de la gravite').
 
% PNE-04
% SI pneumonie de severite moderee ou elevee, ou suspicion de sepsis
% ALORS envisager des examens microbiologiques selon les indications cliniques.
regle(gr2_pne_04, pneumonie_communautaire,
      [severite_moderee_ou_elevee_ou_suspicion_sepsis],
      0.0,
      'NICE [S6] - Examens microbiologiques selon la severite et les indications').
 
 
% =========================================================
% 4. MONONUCLEOSE INFECTIEUSE
% =========================================================
 
% MON-01
% SI fievre, pharyngite importante, adenopathies cervicales et fatigue marquee
% ALORS envisager une mononucleose infectieuse.
regle(gr2_mon_01, mononucleose_infectieuse,
      [fievre, pharyngite, adenopathies_cervicales, fatigue],
      0.0,
      'CDC [S8] - Symptomes frequents de la mononucleose infectieuse').
 
% MON-02
% SI presentation atypique ou distinction entre infection EBV recente et ancienne necessaire
% ALORS envisager une serologie EBV VCA IgM, VCA IgG et EBNA.
regle(gr2_mon_02, mononucleose_infectieuse,
      [presentation_atypique_ou_differenciation_ebv_recent_ancien],
      0.0,
      'CDC [S9] - Serologie EBV et interpretation des anticorps').
 
% MON-03
% SI mononucleose suspectee et NFS realisee
% ALORS rechercher une lymphocytose et des lymphocytes atypiques comme elements d'appui.
regle(gr2_mon_03, mononucleose_infectieuse,
      [suspicion_mononucleose, nfs_realisee],
      0.0,
      'CDC [S8] - Anomalies hematologiques possibles').
 
% MON-04
% SI mononucleose suspectee ou confirmee et douleur abdominale intense ou traumatisme
% ALORS signaler une complication splenique possible et recommander une evaluation urgente.
regle(gr2_mon_04, mononucleose_infectieuse,
      [mononucleose_suspectee_ou_confirmee, douleur_abdominale_intense_ou_traumatisme_abdominal],
      0.0,
      'CDC [S8] - Splenomegalie et risque de rupture de la rate').
 
 
% =========================================================
% 5. PYELONEPHRITE AIGUE
% =========================================================
 
% PYE-01
% SI fievre, douleur lombaire ou du flanc et frissons ou nausees/vomissements
% ALORS envisager une pyelonephrite et realiser une evaluation urinaire.
regle(gr2_pye_01, pyelonephrite_aigue,
      [fievre, douleur_lombaire_ou_flanc, frissons_ou_nausees_ou_vomissements],
      0.0,
      'EAU [S10] - Tableau clinique evocateur de pyelonephrite').
 
% PYE-02
% SI pyelonephrite suspectee
% ALORS demander une analyse d'urines et une culture avec antibiogramme.
regle(gr2_pye_02, pyelonephrite_aigue,
      [suspicion_pyelonephrite],
      0.0,
      'EAU [S10] et NICE [S11] - Analyse et culture urinaires').
 
% PYE-03
% SI pyelonephrite suspectee et antecedent de calculs ou obstruction possible
% ou fonction renale alteree
% ALORS envisager une imagerie pour rechercher un obstacle ou une complication.
regle(gr2_pye_03, pyelonephrite_aigue,
      [suspicion_pyelonephrite, calculs_ou_obstruction_ou_fonction_renale_alteree],
      0.0,
      'EAU [S10] - Imagerie selon les facteurs de risque et l evolution').
 
% PYE-04
% SI pyelonephrite suspectee et signes de sepsis ou grossesse ou deshydratation importante
% ALORS recommander une evaluation medicale rapide ou specialisee.
regle(gr2_pye_04, pyelonephrite_aigue,
      [pyelonephrite_suspectee, sepsis_ou_grossesse_ou_deshydratation_importante],
      0.0,
      'NICE [S11, S12] - Orientation en cas de maladie grave, grossesse ou hydratation impossible').
 
 
% =========================================================
% EXAMENS DE CONFIRMATION
% Format : examen_confirmation(Hypothese, Examen, Source).
% =========================================================
 
% COVID-19
examen_confirmation(covid_19, naat_sars_cov2,
    'OMS [S2] - NAAT pour rechercher le SARS-CoV-2').
examen_confirmation(covid_19, rt_pcr_sars_cov2,
    'OMS [S2] - RT-PCR sur prelevement respiratoire').
 
% Rougeole
examen_confirmation(rougeole, rt_pcr_rougeole,
    'CDC [S4, S5] - RT-PCR sur prelevement respiratoire').
examen_confirmation(rougeole, igm_rougeole,
    'CDC [S5] - Recherche des IgM specifiques de la rougeole').
 
% Pneumonie communautaire
examen_confirmation(pneumonie_communautaire, radiographie_thorax,
    'IDSA/ATS [S7] - Imagerie thoracique pour documenter une atteinte pulmonaire').
examen_confirmation(pneumonie_communautaire, culture_crachats,
    'NICE [S6] - Culture des expectorations selon severite et indications').
examen_confirmation(pneumonie_communautaire, hemoculture,
    'NICE [S6] - Hemocultures selon severite et indications').
 
% Mononucleose infectieuse
examen_confirmation(mononucleose_infectieuse, serologie_ebv_vca,
    'CDC [S9] - Serologie EBV VCA IgM et VCA IgG').
examen_confirmation(mononucleose_infectieuse, serologie_ebv_ebna,
    'CDC [S9] - Anticorps EBNA pour interpreter le stade de l infection').
 
% Pyelonephrite aigue
examen_confirmation(pyelonephrite_aigue, bandelette_urinaire,
    'EAU [S10] et NICE [S11] - Analyse urinaire').
examen_confirmation(pyelonephrite_aigue, culture_urine,
    'EAU [S10] et NICE [S11] - Culture d urine').
examen_confirmation(pyelonephrite_aigue, antibiogramme,
    'EAU [S10] et NICE [S11] - Sensibilite de la bacterie aux antibiotiques').
examen_confirmation(pyelonephrite_aigue, echographie_renale,
    'EAU [S10] - Imagerie selon les facteurs de risque ou l evolution').
 
 
% =========================================================
% EXAMENS D'EXCLUSION : LIMITES DU DOSSIER
% =========================================================
% Le README demande de ne declarer que les resultats negatifs
% qui permettent reellement d ecarter une maladie.
% Le dossier de recherche ne fournit pas de test negatif unique
% permettant d exclure avec certitude les cinq maladies ci-dessus.
% On ne cree donc pas de faits examen_exclusion/3 non justifies.
%
% COVID-19 : un test antigenique negatif ne suffit pas toujours.
% Rougeole : une IgM negative tres precoce ne suffit pas.
% Pneumonie : aucun examen negatif unique n est donne comme exclusion absolue.
% Mononucleose : le Monospot n est pas recommande pour un usage general par le CDC.
% Pyelonephrite : une bandelette urinaire negative n exclut pas toujours l infection.
%
% =========================================================
% FIN DU BLOC GROUPE 2 - TROISIEME SELECTION
% =========================================================


