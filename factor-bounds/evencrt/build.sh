set -eu
g=${GMP_PREFIX:-/opt/homebrew}
for b in 6 11; do
 clang++ -O3 -std=c++17 -DGRID=$b -isystem "$g/include" -L"$g/lib" even.cpp -lgmpxx -lgmp -o even$b
done
