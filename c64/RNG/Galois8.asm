; Galois8.asm
; Pseudo random number generator
; (c) Morten Perriard 2026

; 8-bit Galois LFSR, by White Flame
; https://codebase64.net/doku.php?id=base:small_fast_8-bit_prng
; A tiny 8-bit random generator with an 8bit state. It goes through
; all 256 values once, in a fixed order, before repeating

; Cycles: next takes 21.5 cycles on average, 17 to 22, plus 6 for the jsr. A branch
; across a page boundary adds 1. seed takes 10
; Bytes: 19 in all, seed 4 and next 15. The 1 byte of state is an operand in next
; Quality: poor, but fine for simple variation, like picking a drum variant. Every
; value comes exactly once per period, but each number decides the next: it is the
; number shifted left, with the feedback eor about half the time. So a number and
; the next correlate strongly (+0.50), only 256 of the 65536 possible pairs of
; numbers occur, and seeds next to each other give similar numbers

; feedback values that give the full cycle of 256:
; $1d, $2b, $2d, $4d, $5f, $63, $65, $69, $71, $87, $8d, $a9, $c3, $cf, $e7, $f5
FEEDBACK = $1d

            .optional           ; only assembled if seed or next is used

; Seed the RNG with value in a
seed:
            sta state
            rts

; Generate next random number, returned in a
next:
state = _+1
            lda #0
            beq _eor        ; 0 would shift to 0 forever: eor instead
            asl
            beq _done       ; $80 shifts to 0: no eor, so 0 is in the cycle
            bcc _done       ; no bit shifted out: no eor
_eor:
            eor #FEEDBACK
_done:
            sta state
            rts

            .end
