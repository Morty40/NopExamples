all: VicAndVdc.prg

%.prg: %.asm
	nopa $< -o $@ --vice $(basename $@).vmc -t c128

clean:
	rm -f *.prg *.vmc

vice: all
	x128 -moncommands VicAndVdc.vmc -autostartprgmode 1 -autostart VicAndVdc.prg
