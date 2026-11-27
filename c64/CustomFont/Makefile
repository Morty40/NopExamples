
%.prg: %.asm
	nopa $< -o $@ --vice $(basename $@).vmc -t c64

clean:
	rm -f *.prg *.vmc

all: CustomFont.prg

vice: all
	x64sc -moncommands CustomFont.vmc -autostartprgmode 1 -autostart CustomFont.prg
