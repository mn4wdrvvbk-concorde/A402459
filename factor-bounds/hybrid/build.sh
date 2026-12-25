set -eu
g=${GMP_PREFIX:-/opt/homebrew}
for b in 6 9 11; do
 clang++ -O3 -std=c++17 -pthread -DGRID=$b -DWORKERS=${WORKERS:-2} -isystem "$g/include" -L"$g/lib" hybrid.cpp -lgmpxx -lgmp -o hybrid$b
done
