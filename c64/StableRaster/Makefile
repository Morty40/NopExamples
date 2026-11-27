
%.prg: %.asm
	nopa $< -o $@ --vice $(basename $@).vmc -t c64

clean:
	rm -f *.prg *.vmc

all: StableRaster.prg

vice: all
	x64sc -moncommands StableRaster.vmc -autostartprgmode 1 -autostart StableRaster.prg
