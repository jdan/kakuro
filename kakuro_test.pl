:- begin_tests(kakuro).

:- consult('kakuro.pl').

setup_basic_intersection :-
    retractall(slot(_, _, _)),
    retractall(cell(_, _, _)),
    assertz(slot(a, 4, 2)),
    assertz(slot(b, 3, 2)),
    assertz(cell(x, a, 1)),
    assertz(cell(x, b, 1)).

setup_impossible_intersection :-
    retractall(slot(_, _, _)),
    retractall(cell(_, _, _)),
    assertz(slot(a, 4, 2)),
    assertz(slot(b, 16, 2)),
    assertz(cell(x, a, 1)),
    assertz(cell(x, b, 1)).

cleanup_facts :-
    retractall(slot(_, _, _)),
    retractall(cell(_, _, _)).

test(slot_candidates_for_4_over_2, [setup(setup_basic_intersection), cleanup(cleanup_facts)]) :-
    slot_candidates(a, Candidates),
    assertion(Candidates == [[1, 3], [3, 1]]).

test(slot_candidates_for_3_over_2, [setup(setup_basic_intersection), cleanup(cleanup_facts)]) :-
    slot_candidates(b, Candidates),
    assertion(Candidates == [[1, 2], [2, 1]]).

test(intersection_candidates, [setup(setup_basic_intersection), cleanup(cleanup_facts)]) :-
    cell_candidates(x, Candidates),
    assertion(Candidates == [1]).

test(forced_intersection, [setup(setup_basic_intersection), cleanup(cleanup_facts)]) :-
    forced(x, Digit),
    assertion(Digit == 1).

test(explain_forced_intersection, [setup(setup_basic_intersection), cleanup(cleanup_facts)]) :-
    explain_forced(x, Explanation),
    assertion(Explanation == explanation(x, 1, [
        slot(a, 1, 4, 2, [[1, 3], [3, 1]]),
        slot(b, 1, 3, 2, [[1, 2], [2, 1]])
    ])).

test(impossible_intersection_has_no_candidates, [setup(setup_impossible_intersection), cleanup(cleanup_facts)]) :-
    cell_candidates(x, Candidates),
    assertion(Candidates == []).

test(impossible_intersection_is_not_forced, [fail, setup(setup_impossible_intersection), cleanup(cleanup_facts)]) :-
    forced(x, _).

:- end_tests(kakuro).
