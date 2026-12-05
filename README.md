# BABKA

Tests for [Ferdek](https://github.com/ferdek-lang/ferdek). Babka Kiepska checks everything and points out
every mistake.

## Install

With [Cycu](https://github.com/ferdek-lang/cycu) - add a line to `Cycufile` and run `cycu`:

```
babka
```

(`ferdek nowy` puts it there already.)

## Writing tests

Name test files `*_test.ferdek`; `ferdek test` runs them all.

```ferdek
CO JEST KURDE
O KOGO MOJE PIĘKNE OCZY WIDZĄ babka

W MORDĘ JEŻA GRUPA("kanapa", JAK ROBIĆ ŻEBY SIĘ NIE NAROBIĆ() NO DOBRZE ALE CO JA Z TEGO BĘDĘ MIAŁ
    W MORDĘ JEŻA PRZYPADEK("do góry", JAK ROBIĆ ŻEBY SIĘ NIE NAROBIĆ() NO DOBRZE ALE CO JA Z TEGO BĘDĘ MIAŁ
        W MORDĘ JEŻA MA BYĆ RÓWNE("ŻÓŁW", W MORDĘ JEŻA KANAPA DO GÓRY("żółw"))
    DO WIDZENIA PANU)
DO WIDZENIA PANU)

W MORDĘ JEŻA BABKA PODSUMUJ
MOJA NOGA JUŻ TUTAJ NIE POSTANIE
```

```
✓ kanapa do góry

Zaliczone: 1, oblane: 0, pominięte: 0
BABKA ZADOWOLONA!
```

- `PRZYPADEK(nazwa, funkcja)` - one test case. A failed assertion fails the case but the rest of it still
  runs; an exception fails only this case.
- `GRUPA(nazwa, funkcja)` - groups cases (and groups); names are joined in the report.
- `PRZED_KAŻDYM(funkcja)`, `PO_KAŻDYM(funkcja)` - run around every case in this group and the groups inside it.
- `BABKA PODSUMUJ` - the report at the end of the file; exit code 1 when anything failed.
- Assertions outside a `PRZYPADEK` count as tests of their own (the old BABKA style still works).
- `BABKA_TYLKO=fragment` (environment) - only cases whose full name contains the fragment.

## Assertions

| Assertion | Checks |
|---|---|
| `MA BYĆ RÓWNE(oczekiwane, rzeczywiste)` | equal |
| `MOJE LEPSZE(nieoczekiwane, rzeczywiste)` | not equal |
| `TAK JEST I KROPKA(warunek)` / `GUZIK PRAWDA(warunek)` | true / false |
| `ZERO(x)` / `PIENIĄDZE SĄ(x)` | null / not null |
| `TEN SAM BAJZEL(a, b)` / `DZIŚ GORSZY BAJZEL(a, b)` | same / different |
| `JA TU RZĄDZĘ(wynik)` / `NIKT LEPIEJ ODE MNIE(wynik)` | operation true / false |
| `MA_RZUCIĆ(funkcja)`, `MA_RZUCIĆ_Z(funkcja, fragment)` | the function throws (with the fragment in the message) |
| `MA_ZAWIERAĆ(gdzie, co)` | array element, text fragment or map key |
| `MNIEJ_WIĘCEJ(oczekiwane, rzeczywiste, tolerancja)` | numbers within tolerance |
| `MA_BYĆ_TYPU(x, "TEKST")` | type name as from `CO TO ZA TYP` |
| `WSZYSCY OBLANI(powód)`, `OLEWAM TO(powód)`, `WYGRAŁAM()` | fail / skip / pass |

Failures say what was expected and what came:

```
✗ matma dodawanie
    MA BYĆ RÓWNE: oczekiwane 5, a jest 4
```

## Layout

`babka.ferdek` imports `babka/stan` (counters, report data), `babka/asercje`, `babka/przypadki` (groups,
cases, hooks) and `babka/raport`. `make test` runs the tests in `tests/`.
