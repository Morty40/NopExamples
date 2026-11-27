
%.prg: %.asm
	nopa $< -o $@ --vice $(basename $@).vmc -t c64

clean:
	rm -f *.prg *.vmc

all: RNG.prg

vice: all
	x64sc -moncommands RNG.vmc -autostartprgmode 1 -autostart RNG.prg
