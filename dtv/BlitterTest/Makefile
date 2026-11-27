
%.prg: %.asm
	nopa $< -o $@ --vice $(basename $@).vmc -t dtv

clean:
	rm -f *.prg *.vmc

all: BlitterTest.prg

vice: all
	x64dtv -moncommands BlitterTest.vmc -autostartprgmode 1 -autostart BlitterTest.prg
