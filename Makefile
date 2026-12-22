flags = -std=gnu90 -O3 -Wno-unused-result
all: ms sample_stats stats
ms: ms.c streec.c rand1t.c
	gcc $(flags) -o ms ms.c streec.c rand1t.c -lm
sample_stats: sample_stats.c
	gcc $(flags) -o sample_stats sample_stats.c tajd.c -lm
stats: stats.c
	gcc $(flags) -o stats stats.c -lm
with1: ms.c streec.c rand1.c
	gcc $(flags) -o ms ms.c streec.c rand1.c -lm
with1t: ms.c streec.c rand1.c
	gcc $(flags) -o ms ms.c streec.c rand1t.c -lm
with2: ms.c streec.c rand2.c
	gcc $(flags) -o ms ms.c streec.c rand2.c -lm
with2t: ms.c streec.c rand2t.c
	gcc $(flags) -o ms ms.c streec.c rand2t.c -lm
test: ms sample_stats stats
	bash test.sh
clean:
	rm -f *~ *.o ms sample_stats stats
