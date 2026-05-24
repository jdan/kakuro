# Kakuro Prolog Query Engine

This is a tiny Prolog-native Kakuro constraint engine.

Facts use this shape:

```prolog
slot(Name, Sum, Length).
cell(Cell, Slot, Position).
```

`Position` is 1-based within the slot.

The starter example represents: a `4` over `2` squares intersects with a `3` over `2` squares at their first square.

```prolog
slot(a, 4, 2).
slot(b, 3, 2).

cell(x, a, 1).
cell(x, b, 1).
```

## Running

From this directory:

```sh
swipl example.pl
```

Then try:

```prolog
?- slot_candidates(a, A).
A = [[1, 3], [3, 1]].

?- slot_candidates(b, B).
B = [[1, 2], [2, 1]].

?- cell_candidates(x, Digits).
Digits = [1].

?- forced(x, D).
D = 1.

?- explain_forced(x, Explanation).
Explanation = explanation(x, 1, [slot(a, 1, 4, 2, [[1, 3], [3, 1]]), slot(b, 1, 3, 2, [[1, 2], [2, 1]])]).
```

Exit SWI-Prolog with:

```prolog
?- halt.
```

## Testing

Run the test suite with:

```sh
swipl -q -s kakuro_test.pl -g run_tests,halt
```

## Adding More Queries

Edit or create another `.pl` file that consults `kakuro.pl`:

```prolog
:- consult('kakuro.pl').

slot(across1, 17, 2).
slot(down1, 16, 2).

cell(c1, across1, 1).
cell(c1, down1, 2).
```

Then run:

```sh
swipl your_file.pl
```
