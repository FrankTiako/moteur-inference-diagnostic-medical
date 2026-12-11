:- encoding(utf8).

%% moteur_inference.pl : moteur d'inférence (Groupe 5)

%% Module et directives
:- module(moteur_inference, [ verifier_bases/0 ]).

:- multifile regle/5.
:- discontiguous regle/5.

%% Chargement des bases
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

%% Vérification des bases 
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