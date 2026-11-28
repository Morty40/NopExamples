; Main.asm
; Pseudo random number generator example
; (c) Morten Perriard 2026

			; BASIC start
			@basic.start()
			@basic.sys(2026, start)
			@basic.end()

SCREEN		= $0400

start:
			; seed the RNG
			lda #42
			jsr rng.seed

			; generate random chars on screen
			ldx #0
_0:
			jsr rng.next
			sta SCREEN,x
			inx
			bne _0
			rts

			.import "TinyRand8.asm", "rng"
