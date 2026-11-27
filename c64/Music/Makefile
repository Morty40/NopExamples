
%.prg: %.asm
	nopa $< -o $@ --vice $(basename $@).vmc -t c64

clean:
	rm -f *.prg *.vmc

all: Music.prg

vice: all
	x64sc -moncommands Music.vmc -autostartprgmode 1 -autostart Music.prg
