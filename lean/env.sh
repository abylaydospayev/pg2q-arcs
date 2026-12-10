# Source this file. Set MATHLIB_LAKE to the .lake directory of any Lake project whose
# Mathlib is built at the revision given in README.md, e.g.
#   export MATHLIB_LAKE=/path/to/project/.lake
: "${MATHLIB_LAKE:?set MATHLIB_LAKE to a .lake directory with Mathlib built (see README.md)}"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && (pwd -W 2>/dev/null || pwd))"
SEP=":"; case "$(uname -s)" in MINGW*|MSYS*|CYGWIN*) SEP=";";; esac
MATHLIB_PATH=""
for d in Cli batteries Qq aesop proofwidgets importGraph LeanSearchClient plausible mathlib; do
  MATHLIB_PATH="$MATHLIB_PATH$SEP$MATHLIB_LAKE/packages/$d/.lake/build/lib/lean"
done
export PATH="$HOME/.elan/bin:$PATH"
LEANCHECKER="$(dirname "$(elan which lean 2>/dev/null || command -v lean)")/leanchecker"
[ -x "$LEANCHECKER.exe" ] && LEANCHECKER="$LEANCHECKER.exe"
