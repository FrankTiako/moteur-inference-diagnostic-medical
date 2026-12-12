:- encoding(utf8).

%% moteur_inference.pl : Moteur d'inférence médical(Groupe 5)


%% -------------------------------------------------------------------------------------------------
%% 1. DECLARATION DES MODULES ET EXPORT
%% -------------------------------------------------------------------------------------------------

:- module(moteur_inference, [ verifier_bases/0 ]).

:- multifile regle/5.
:- discontiguous regle/5.



%% ------------------------------------------------------------------------------------------------------
%% 2. CHARGEMENT DES BASES DE CONNAISSANCES
%%-------------------------------------------------------------------------------------------------------

:- dynamic dossier_projet/1.
:- prolog_load_context(directory, Dir), assertz(dossier_projet(Dir)).

charger_base(Nom) :-
    dossier_projet(Dir),
    atomic_list_concat([Dir, '/connaissances/', Nom, '.pl'], Fichier),
    (   exists_file(Fichier)
    ->  ensure_loaded(Fichier)
    ;   format(user_error, "Base absente : ~w~n", [Fichier])
    ).

:- charger_base(maladies_febriles).
:- charger_base(maladies_respiratoires).
:- charger_base(maladies_digestives).



%% ---------------------------------------------------------------------------------------------------------
%% 3. POINT D'ENTREE DU MOTEUR(orchestration)
%% ---------------------------------------------------------------------------------------------------------
%% Signature attendue: diagnostic(+faits, -Hypothèses)
%% 
%% Enchainement des 4 étapes
%% Etape A: Nettoyer et verifier la liste des faits reçus
%% Etape B: Trouver toutes les règles dont les antécedents sont satisfaits
%% Etape C: Regrouper les regles déclenchées par maladie(agregation)
%% Etape D: Calculer les scores et trier les hypothèses du plus grand au plus petit


%%-------------------------------------------------------------------------------------------------------
%% 4.A- PREPARATION ET NORMALISATION DES FAITS
%%--------------------------------------------------------------------------------------------------------
%% - Gérer les cas où la liste de faits reçue est vide[]
%% - Supprimer les eventuels doublons dans les faits envoyés par l'interface
%% - Vérifier que les noms des faits respectent la convention (minuscules, '_')


%% --------------------------------------------------------------------------------------------------------- 
%% 4.B - SELECTION DES REGLES DECLENCHABLES
%% ---------------------------------------------------------------------------------------------------------
%% - Parcourir les faits regle(IdRegle, Hypotheses, Antecedents, Score, Source)
%% - Ignorer les regles mal formées (antécedent vides [] ou score hore [0;1])
%% - Vérifier que tous les atomes de Antécedents sont présent dans Faits
%% - Retenir chaque règle validée avec ses informations utiles


%% ------------------------------------------------------------------------------------------------------------ 
%% 4.C- REGROUPEMENT PAR HYPOTHESE / MALADIE
%% ------------------------------------------------------------------------------------------------------------
%% - Rassembler toutes les regles declanchées qui concernent la meme hypothèse
%% - Eviter d'afficher 2 fois la même maladie dans la réponse finale
%% - Pour chaque maladie, conserver:
%% - * l'identifiant de la maladie(Hypothese)
%% - * la liste des IdRegle activés
%% - * la liste sans doublon des sources medicales
%% - * la liste sans doublon des faits qui ont servi


%%-------------------------------------------------------------------------------------------------------------
%% 4.D- CALCUL DU SCORE ET TRI FINAL 
%% -------------------------------------------------------------------------------------------------------------
%% - Appliquer les regles du calcul de score retenue
%% - Construire la structure finale de chaque hypothèse(dictionnaire ou termes prolog)
%% - Trier les hypothèses par score décroissant (et departager en cas d'égalité)


%%-----------------------------------------------------------------------------------------------------------
%% 5. OUTIL DE VERFICATION DES BASES 
%%----------------------------------------------------------------------------------------------------------- 

verifier_bases :-
    forall(( regle(Id, _, A, S, _), probleme(A, S, P) ),
           format("PROBLEME ~w : ~w~n", [Id, P])),
    findall(Id, regle(Id, _, _, _, _), Ids),
    sort(Ids, Uniques),
    forall(( member(Id, Uniques),
             findall(x, member(Id, Ids), L),
             L = [_, _|_] ),
           format("PROBLEME : id en double ~w~n", [Id])).

probleme(A, _, antecedents_vides)       :- A == [].
probleme(A, _, fait_non_conforme(F))    :- is_list(A), member(F, A), \+ nom_valide(F).
probleme(_, S, score_hors_0_1)          :- ( \+ number(S) ; S < 0 ; S > 1 ).

% minuscules, chiffres et '_' uniquement (donc ni accent ni espace)
nom_valide(X) :-
    atom(X),
    atom_codes(X, Codes),
    forall(member(C, Codes),
           (   between(0'a, 0'z, C)
           ;   between(0'0, 0'9, C)
           ;   C == 0'_
           )).
