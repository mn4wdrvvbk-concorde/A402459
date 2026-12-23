# Sourced by the two numerical replays, from this directory.
set -eu
export PYTHONDONTWRITEBYTECODE=1
python3 -c 'import sys; assert sys.version_info >= (3,9); sys.exit(0 if __debug__ else "Enable Python assertions")'
if [ -z "${GMP_PREFIX:-}" ]; then
  if [ -f /opt/homebrew/opt/gmp/include/gmpxx.h ]; then
    GMP_PREFIX=/opt/homebrew/opt/gmp
  elif command -v brew >/dev/null 2>&1; then
    GMP_PREFIX=$(brew --prefix gmp 2>/dev/null || true)
  fi
fi
if [ -n "${GMP_PREFIX:-}" ]; then
  export CPLUS_INCLUDE_PATH="$GMP_PREFIX/include${CPLUS_INCLUDE_PATH:+:$CPLUS_INCLUDE_PATH}"
  export LIBRARY_PATH="$GMP_PREFIX/lib${LIBRARY_PATH:+:$LIBRARY_PATH}"
fi
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
build(){
  name=$1
  shift
  "${CXX:-c++}" -std=c++17 -O3 -DH="$holes" -o "$tmp/$name" "$@"
}
