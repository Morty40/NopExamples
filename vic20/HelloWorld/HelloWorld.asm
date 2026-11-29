; HelloWorld.asm
; Print HELLO WORLD on the VIC-20, without a memory expansion, and return to BASIC
; (c) Morten Perriard 2026

; BASIC ROM routine: print the zero-terminated string at a=lo, y=hi
BASIC_ROM_STROUT = $cb1e

			; BASIC start
			@basic.start()
			@basic.sys(2026, start)
			@basic.end()
start:
			; text pointer in a=lo, y=hi
			@lday(text)
			jmp BASIC_ROM_STROUT	; its rts returns to BASIC

			; STROUT prints PETSCII, not screen codes (the default encoding)
			.encoding ENCODING_PETSCII_UPPER
text:		.string "HELLO WORLD"
