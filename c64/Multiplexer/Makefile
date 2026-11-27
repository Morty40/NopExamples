
%.prg: %.asm
	nopa $< -o $@ --vice $(basename $@).vmc -t c64

clean:
	rm -f *.prg *.vmc

all: Multiplexer.prg

vice: all
	x64sc -moncommands Multiplexer.vmc -autostartprgmode 1 -autostart Multiplexer.prg
