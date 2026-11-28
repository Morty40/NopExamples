all: BasicMandelbrot.prg

%.prg: %.asm
	nopa $< -o $@ -t c64

clean:
	rm -f *.prg

vice: all
	x64sc -autostartprgmode 1 -autostart BasicMandelbrot.prg
