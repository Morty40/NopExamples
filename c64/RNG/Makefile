all: Main.prg

%.prg: %.asm
	nopa $< -o $@ --vice $(basename $@).vmc -t c64

Main.prg: Rng.asm

clean:
	rm -f *.prg *.vmc

vice: all
	x64sc -moncommands Main.vmc -autostartprgmode 1 -autostart Main.prg
