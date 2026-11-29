all: BasicGraphics.prg

%.prg: %.asm %.bas
	nopa $< -o $@ -t c128

clean:
	rm -f *.prg

vice: all
	x128 -autostartprgmode 1 -autostart BasicGraphics.prg
