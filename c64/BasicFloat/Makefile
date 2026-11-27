
%.prg: %.asm
	nopa $< -o $@ --vice $(basename $@).vmc -t c64

clean:
	rm -f *.prg *.vmc

all: BasicFloat.prg

vice: all
	x64sc -moncommands BasicFloat.vmc -autostartprgmode 1 -autostart BasicFloat.prg
