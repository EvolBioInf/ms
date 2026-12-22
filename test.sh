comp() {
    d=$(diff ./res/r$a.txt $out)
    if [[ $d != "" ]]; then
	echo "test $a: FAIL, $d"
    else
	echo "test $a: PASS"
    fi
    rm $out
}

seed="0 0 1"
tests[1]="./ms 4 2 -t 5.0 -seed $seed"
tests[2]="./ms 5 2 -T -seed $seed"
tests[3]="./ms 5 2 -T -r 3. 1000 -seed $seed"
tests[4]="./ms 10 3 -s 7 -seed $seed"
tests[5]="./ms 5 2 -t 3.0 -s 5 -seed $seed"
tests[6]="./ms 15 1000 -t 10.004 -r 100.0 2501 -seed $seed"
tests[7]="./ms 15 1000 -t 2.0 -I 3 10 4 1 5.0 -seed $seed"
tests[8]="./ms 15 1000 -t 2.0 -I 3 10 4 1 5.0 -m 1 2 10.0 -m 2 1 9.0 -seed $seed"
tests[9]="./ms 15 1000 -t 6.4 -eN 0.3 0.5 -eG .3 7.0 -seed $seed"
tests[10]="./ms 1 2 -t 4.0 -eA 2.0 1 1 -seed $seed"
# test[11] is specified separately
tests[12]="./ms 15 1000 -t 2.0 -eN 1.0 .1 -eN 2.0 4.0 -seed $seed"
tests[13]="./ms 11 3 -t 2.0 -I 2 1 10 -ej 6.0 1 2 -seed $seed"
tests[14]="./ms 15 1000 -t 6.4 -G 6.93 -eG 0.2 0.0 -eN 0.3 0.5 -seed $seed"
tests[15]="./ms 15 100 -t 11.2 -I 2 3 12 -g 1 44.36 -n 2 0.125 -eg 0.03125 1 0.0 -en 0.0625 2 0.05 -ej 0.09375 2 1 -seed $seed"
tests[16]="./ms 15 100 -t 2.8 -I 2 3 12 -g 1 11.09 -n 1 4.0 -n 2 0.5 -eg 0.125 1 0.0 -en 0.25 2 .2 -ej 0.375 2 1 -seed $seed"
tests[17]="./ms 15 100 -t 3.0 -I 6 0 7 0 0 8 0 -m 1 2 2.5 -m 2 1 2.5 -m 2 3 2.5 -m 3 2 2.5 -m 4 5 2.5 -m 5 4 2.5 -m 5 6 2.5 -m 6 5 2.5 -em 2.0 3 4 2.5 -em 2.0 4 3 2.5 -seed $seed"

for a in $(seq 10); do
    test="${tests[$a]}"
    out=$(mktemp)
    $test > $out
    comp
done
a=11
out=$(mktemp)
./ms 5 2 -t tbs -r tbs 1000 -seed $seed < thetarho > $out
comp
for a in $(seq 12 17); do
    test="${tests[$a]}"
    out=$(mktemp)
    $test > $out
    comp
done
a=18
out=$(mktemp)
./ms 30 4 -t 3.0 -seed $seed |
    ./sample_stats > $out
comp
a=19
out=$(mktemp)
./ms 30 10000 -t 3.0 -eN .2 0.1 -seed $seed |
    ./sample_stats |
    cut -f 6 |
    ./stats 0.025 0.5 0.975 > $out
comp
