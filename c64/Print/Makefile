
%.prg: %.asm
	nopa $< -o $@ --vice $(basename $@).vmc -t c64

clean:
	rm -f *.prg *.vmc

all: Print.prg

vice: all
	x64sc -moncommands Print.vmc -autostartprgmode 1 -autostart Print.prg
