set -eu
while read -r n f i m b; do
 echo "$n"
 python3 -B launch.py "$n" "$f" "$i" "$m" "$b"
done < jobs.txt
