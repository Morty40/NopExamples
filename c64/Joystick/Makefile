
%.prg: %.asm
	nopa $< -o $@ --vice $(basename $@).vmc -t c64

clean:
	rm -f *.prg *.vmc

all: Joystick.prg

vice: all
	x64sc -moncommands Joystick.vmc -autostartprgmode 1 -autostart Joystick.prg
