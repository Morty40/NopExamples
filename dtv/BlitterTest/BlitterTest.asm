; BlitterTest.asm
; The C64 DTV's blitter: fill the screen, draw rainbow bars in the color RAM, and scroll a text
; (c) Morten Perriard 2026

SCREEN		= $0400
COLOR_RAM	= $01d800					; where the color RAM is in the DTV's 2M of RAM, which the blitter works in
SCROLL_ROW	= 12
SCROLL_LINE	= SCREEN + 40*SCROLL_ROW

BARS		= (VIC_COLOR_BLUE, VIC_COLOR_LIGHT_BLUE, VIC_COLOR_CYAN, VIC_COLOR_LIGHT_GREEN, VIC_COLOR_GREEN, VIC_COLOR_YELLOW, VIC_COLOR_ORANGE, VIC_COLOR_LIGHT_RED, VIC_COLOR_RED, VIC_COLOR_PURPLE, VIC_COLOR_DARK_GREY, VIC_COLOR_GREY, VIC_COLOR_WHITE)

			.import "BlitterTest.py"

			; BASIC start
			@basic.start()
			@basic.sys(2026, start)
			@basic.end()

start:
			lda #VIC_EXTENDED_ON				; the blitter is only there with the extended registers on
			sta VIC_EXTENDED
			lda #VIC_COLOR_BLACK
			sta VIC_BORDER_COLOR
			sta VIC_BACKGROUND_COLOR0

			; fill the screen with solid blocks, and the scroll line with spaces: the same byte, again and again
			@blit(SCREEN, block, 1000, stepA=0)
			@blit(SCROLL_LINE, space, 40, stepA=0)

			; the rainbow bars: 40 bytes of the same color for each row, then on to the next color
			@blit(COLOR_RAM, bars, 1000, stepA=0, lineA=(40, 1))

frame:
			; wait for raster line 255, in the bottom border
			lda #$ff
_wait:		cmp VIC_RASTER_COUNTER
			bne _wait

			dec scrollX
			bpl _scroll
			lda #7
			sta scrollX
			jsr moveLine

_scroll:	lda scrollX						; 38 columns, so the characters scroll in and out under the border
			sta VIC_CONTROL_SCROLL_X
			jmp frame

; every 8 pixels: move the line one character to the left, with the blitter, and add the next character
moveLine:
			@blit(SCROLL_LINE, SCROLL_LINE + 1, 39)
			ldx textIndex
			lda text,x
			bne _character
			ldx #0							; from the start of the text again
			lda text
_character:	sta SCROLL_LINE + 39
			inx
			stx textIndex
			rts

scrollX:	.byte 7
textIndex:	.byte 0

			.encoding ENCODING_SCREEN_UPPER
text:		.text "THE C64 DTV'S BLITTER CLEARS THE SCREEN, DRAWS THE RAINBOW BARS AND SCROLLS THIS TEXT ...    "
			.byte 0
block:		.byte $a0						; a reversed space
space:		.byte $20
bars:		.byte *BARS, *BARS[-2::-1]		; 25 rows, with white in the middle
