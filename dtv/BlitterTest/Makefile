all: BlitterTest.prg

%.prg: %.asm
	nopa $< -o $@ --vice $(basename $@).vmc -t dtv

clean:
	rm -f *.prg *.vmc

vice: all
	x64dtv -moncommands BlitterTest.vmc -autostartprgmode 1 -autostart BlitterTest.prg
