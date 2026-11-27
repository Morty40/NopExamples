; Print.asm
; Use basic rom to print to screen
; (c) Morten Perriard 2026

; BASIC ROM routine: print the zero-terminated string at a=lo, y=hi
BASIC_ROM_STROUT = $ab1e

			; BASIC start
			@basic.start()
			@basic.sys(2026, start)
			@basic.end()
start:
			; text pointer in a=lo, y=hi
			@lday(text)
			jsr BASIC_ROM_STROUT
			rts

			; STROUT prints PETSCII, not screen codes (the default encoding)
			.encoding ENCODING_PETSCII_UPPER
text:		.string "HELLO WORLD"
