set -eu
g=${GMP_PREFIX:-/opt/homebrew}
for b in 11; do
 clang++ -O3 -std=c++17 -pthread -DGRID=$b -DWORKERS=${WORKERS:-5} -isystem "$g/include" -L"$g/lib" boost.cpp -lgmpxx -lgmp -o boost$b
done
