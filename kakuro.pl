:- use_module(library(clpfd)).

:- dynamic slot/3.
:- dynamic cell/3.

% slot(Name, Sum, Length).
% cell(Cell, Slot, Position).
%
% A cell belongs to one or more slots. Position is 1-based within that slot.

digit(Digit) :-
    between(1, 9, Digit).

combo(Sum, Length, Digits) :-
    length(Digits, Length),
    Digits ins 1..9,
    all_distinct(Digits),
    sum(Digits, #=, Sum),
    labeling([], Digits).

slot_combo(Slot, Digits) :-
    slot(Slot, Sum, Length),
    combo(Sum, Length, Digits).

slot_digit_at(Slot, Position, Digit) :-
    slot_combo(Slot, Digits),
    nth1(Position, Digits, Digit).

cell_candidate(Cell, Digit) :-
    digit(Digit),
    findall(Slot-Position, cell(Cell, Slot, Position), SlotPositions),
    SlotPositions \= [],
    forall(
        member(Slot-Position, SlotPositions),
        slot_digit_at(Slot, Position, Digit)
    ).

cell_candidates(Cell, Digits) :-
    setof(Digit, cell_candidate(Cell, Digit), Digits), !.
cell_candidates(_, []).

forced(Cell, Digit) :-
    cell_candidates(Cell, [Digit]).

slot_candidates(Slot, Candidates) :-
    setof(Digits, slot_combo(Slot, Digits), Candidates), !.
slot_candidates(_, []).

explain_forced(Cell, explanation(Cell, Digit, Slots)) :-
    forced(Cell, Digit),
    findall(
        slot(Slot, Position, Sum, Length, Candidates),
        (
            cell(Cell, Slot, Position),
            slot(Slot, Sum, Length),
            slot_candidates(Slot, Candidates)
        ),
        Slots
    ).
