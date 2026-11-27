
%.prg: %.asm
	nopa $< -o $@ --vice $(basename $@).vmc -t c64

clean:
	rm -f *.prg *.vmc

all: CharScroll.prg

vice: all
	x64sc -moncommands CharScroll.vmc -autostartprgmode 1 -autostart CharScroll.prg
