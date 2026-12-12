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

diagnostic([], []) :- !.
diagnostic(FaitsBruts, Hypotheses) :-
    preparer_faits(FaitsBruts, FaitsValides),
    selectionner_regles(FaitsValides, ReglesActives),
    regrouper_par_hypothese(ReglesActives, GroupesHypotheses),
    calculer_et_trier(GroupesHypotheses, Hypotheses).


%%-------------------------------------------------------------------------------------------------------
%% 4.A- PREPARATION ET NORMALISATION DES FAITS
%%--------------------------------------------------------------------------------------------------------

preparer_faits(FaitsBruts, FaitsValides) :-
    is_list(FaitsBruts),
    include(fait_conforme, FaitsBruts, FaitsFiltres),
    sort(FaitsFiltres, FaitsValides).

fait_conforme(Fait) :-
    atom(Fait),
    Fait \= '',
    atom_chars(Fait, Caracteres),
    forall(member(C, Caracteres), caractere_fait_valide(C)).

caractere_fait_valide(C) :- char_type(C, lower).
caractere_fait_valide(C) :- char_type(C, digit).
caractere_fait_valide('_').
        


%% --------------------------------------------------------------------------------------------------------- 
%% 4.B - SELECTION DES REGLES DECLENCHABLES
%% ---------------------------------------------------------------------------------------------------------

selectionner_regles(FaitsValides, ReglesActives) :-
    findall(
        regle_active(Hypothese, IdRegle, Antecedents, Score, Source),
        (
            regle(IdRegle, Hypothese, Antecedents, Score, Source),
            regle_valide(IdRegle, Hypothese, Antecedents, Score),
            tous_antecedents_presents(Antecedents, FaitsValides)
        ),
        ReglesActives
    ).

    regle_valide(IdRegle, Hypothese, Antecedents, Score) :-
        atom(IdRegle),
        atom(Hypothese),
        is_list(Antecedents),
        Antecedents \= [],
        maplist(fait_conforme, Antecedents),
        number(Score),
        Score >= 0,
        Score =< 1.

    tous_antecedents_presents([], _).
    tous_antecedents_presents([Fait|Reste], FaitsValides) :-
        memberchk(Fait, FaitsValides),
        tous_antecedents_presents(Reste, FaitsValides).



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
