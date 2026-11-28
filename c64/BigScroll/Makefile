all: BigScroll.prg

%.prg: %.asm
	nopa $< -o $@ --vice $(basename $@).vmc -t c64

clean:
	rm -f *.prg *.vmc

vice: all
	x64sc -moncommands BigScroll.vmc -autostartprgmode 1 -autostart BigScroll.prg
