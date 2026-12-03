on_the_left(X, Y) :- X is (Y mod 4 + 1).
on_the_right(X, Y) :- on_the_left(Y, X).
in_front_of(X, Y) :- X is (Y + 2); Y is (X + 2).

result(Result) :- permutation([1, 2, 3, 4], [Mesto_Volk, Mesto_Nif, Mesto_Naf, Mesto_Nuf]),
	on_the_left(Mesto_Volk, Mesto_Naf),
    in_front_of(Mesto_Nuf, Mesto_Naf),
	permutation([flora, sport, kosmos, fauna], [Tema_Volk, Tema_Nif, Tema_Naf, Tema_Nuf]),
    Tema_Volk = fauna,
    Tema_Nuf \= sport,
    ((Tema_Volk = kosmos, L_Nif = Mesto_Volk);
    (Tema_Nif = kosmos, L_Nif = Mesto_Nif);
    (Tema_Naf = kosmos, L_Nif = Mesto_Naf);
    (Tema_Nuf = kosmos, L_Nif = Mesto_Nuf)),
    on_the_right(Mesto_Nif, L_Nif),
	Result = [volk-Tema_Volk, nif-Tema_Nif, naf-Tema_Naf, nuf-Tema_Nuf].
    ? - result(Res).