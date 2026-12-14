all: ms sample_stats stats
ms: ms.c streec.c rand1t.c
	gcc -Wall -O3 -o ms ms.c streec.c rand1t.c -lm
sample_stats: sample_stats.c
	gcc -Wall -O3 -o sample_stats sample_stats.c tajd.c -lm
stats: stats.c
	gcc -Wall -O3 -o stats stats.c -lm
clean:
	rm -f *~ *.o ms sample_stats stats
