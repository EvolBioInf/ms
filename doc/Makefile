text=mslisting
all: $(text).pdf
$(text).pdf: $(text).tex ../ms.c ../sample_stats.c ../tajd.c ../stats.c ../rand1t.c
	latex $(text)
	latex $(text)
	dvipdf $(text)
publish: $(text).pdf
	cp $(text).pdf ~/WinHome/Nextcloud/docs/
clean:
	rm *~ $(text).aux $(text).dvi $(text).log $(text).out $(text).pdf $(text).toc
