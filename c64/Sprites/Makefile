
%.prg: %.asm
	nopa $< -o $@ --vice $(basename $@).vmc -t c64

clean:
	rm -f *.prg *.vmc

all: Sprites.prg

vice: all
	x64sc -moncommands Sprites.vmc -autostartprgmode 1 -autostart Sprites.prg
