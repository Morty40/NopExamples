all: HelloWorld.prg

%.prg: %.asm
	nopa $< -o $@ -t vic20

clean:
	rm -f *.prg

vice: all
	xvic -autostartprgmode 1 -autostart HelloWorld.prg
