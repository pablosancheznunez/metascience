# Contributing to metascience

Questions, errors and ideas are welcome in the
[issues](https://github.com/pablosancheznunez/metascience/issues), in English or Spanish.

## Report an error

Say what you did, what you expected and what happened, with a few lines of code
that anyone can run. Do not attach personal or confidential data.

## Propose a change

1. Open an issue first, unless it is a typing error, so that we agree on what is
   needed before you spend time on it.
2. Make the change in a branch, with a test that fails without it.
3. Describe it in `NEWS.md` if users will notice it.
4. Run `devtools::document()` and `devtools::check()`, and open the pull request.

## Rules of the package

* A result that cannot be verified is reported as unverifiable, never as zero or "no".
* A signal is never presented as proof, and people are never ranked or scored.
* The tools stay independent: none becomes a hard dependency of this package.
* The package makes no network requests.

## Style

* Functions for users start with `ms_`. Names use `snake_case`.
* The catalogue is `inst/extdata/catalogue.json`; the website is built from it.
* See also the [development standards](https://github.com/pablosancheznunez/metascience/blob/main/docs/STANDARDS.md).

New versions are published when something needs to be fixed, not on a schedule.
