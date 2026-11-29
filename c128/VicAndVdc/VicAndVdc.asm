; VicAndVdc.asm
; Print "VIC" on the 40 column VIC-II screen and "VDC" on the 80 column VDC screen.
; Press RUN/STOP to return to BASIC
; (c) Morten Perriard 2026

			; BASIC start
			@basic.start()
			@basic.sys(2026, start)
			@basic.end()

KERNAL_ROM_SWAPPER	= $ff5f			; switch the screen editor between the 40 and 80 column screens
MODE				= $d7			; the active screen: bit 7 is 0 for 40 columns, 1 for 80 columns

start:
			; start on the 40 column screen, whichever screen BASIC is on
			bit MODE
			bpl loop
			jsr KERNAL_ROM_SWAPPER

loop:
			; "VIC" on the 40 column screen
			ldx #0
_vic:		lda vicText,x
			jsr KERNAL_ROM_CHROUT	; keeps x
			inx
			cpx #3
			bne _vic

			jsr KERNAL_ROM_SWAPPER ; switch to the 80 column screen

			; "VDC" on the 80 column screen
			ldx #0
_vdc:		lda vdcText,x
			jsr KERNAL_ROM_CHROUT
			inx
			cpx #3
			bne _vdc

			jsr KERNAL_ROM_SWAPPER	; switch to the 40 column screen

			; until RUN/STOP is pressed
			jsr KERNAL_ROM_STOP
			bne loop
			rts						; back to BASIC, on the 40 column screen

			.encoding ENCODING_PETSCII_UPPER
vicText:	.text "VIC"
vdcText:	.text "VDC"
