set -eu
g=${GMP_PREFIX:-/opt/homebrew}
clang++ -O3 -std=c++17 -isystem "$g/include" -L"$g/lib" more.cpp -lgmpxx -lgmp -o more
