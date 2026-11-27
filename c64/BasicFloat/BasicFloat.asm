; BasicFloat.asm
; Multiply two floating point numbers with the BASIC ROM, and print the result
; (c) Morten Perriard 2026

			; BASIC start
			@basic.start()
			@basic.sys(2026, start)
			@basic.end()

; BASIC ROM routines for floating point numbers, in FAC, the floating point accumulator.
; A pointer to a number or text is in a=lo, y=hi
BASIC_ROM_MOVFM		= $bba2			; load FAC with a number from memory
BASIC_ROM_FMULT		= $ba28			; multiply FAC by a number in memory
BASIC_ROM_FOUT		= $bddd			; convert FAC to text, at $0100, and return a pointer to it
BASIC_ROM_STROUT	= $ab1e			; print text, ending with a zero byte

FACTOR1				= 2.5
FACTOR2				= 4.2

start:
			; print the calculation
			@lday(text)
			jsr BASIC_ROM_STROUT

			; FAC = factor1 * factor2
			@lday(factor1)
			jsr BASIC_ROM_MOVFM
			@lday(factor2)
			jsr BASIC_ROM_FMULT

			; print FAC
			jsr BASIC_ROM_FOUT
			jsr BASIC_ROM_STROUT
			lda #13					; and a new line
			jmp KERNAL_ROM_CHROUT

			; the numbers in BASIC's 5-byte floating point format
factor1:	@basic.float(FACTOR1)
factor2:	@basic.float(FACTOR2)

			; the text, in PETSCII for printing, e.g. "2.5 * 4.2 ="
			.encoding ENCODING_PETSCII_UPPER
text:		.string "{FACTOR1} * {FACTOR2} ="
