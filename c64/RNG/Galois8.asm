; Galois8.asm
; Pseudo random number generator
; (c) Morten Perriard 2026

; 8-bit Galois LFSR, by White Flame
; https://codebase64.net/doku.php?id=base:small_fast_8-bit_prng
; A tiny 8-bit random generator with an 8bit state. It goes through
; all 256 values once, in a fixed order, before repeating

; feedback values that give the full cycle of 256:
; $1d, $2b, $2d, $4d, $5f, $63, $65, $69, $71, $87, $8d, $a9, $c3, $cf, $e7, $f5
FEEDBACK = $1d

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
