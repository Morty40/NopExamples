
%.prg: %.asm
	nopa $< -o $@ --vice $(basename $@).vmc -t c64

clean:
	rm -f *.prg *.vmc

all: ScaleFontX2.prg

vice: all
	x64sc -moncommands ScaleFontX2.vmc -autostartprgmode 1 -autostart ScaleFontX2.prg
