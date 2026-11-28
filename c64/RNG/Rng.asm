; Rng.asm
; Pseudo random number generator
; (c) Morten Perriard 2026

; AX+ Tinyrand8
; https://codebase64.net/doku.php?id=base:ax_tinyrand8
; A fast 8-bit random generator with an internal 16bit state

; constants 217 and 21263 have been derived by simulation
SEED_MAGIC1 = 217
SEED_MAGIC2 = 21263

; Seed the RNG with value in a
seed:
            pha
            and #SEED_MAGIC1
            clc
            adc #lo(SEED_MAGIC2)
            sta a1
            pla
            and #255-SEED_MAGIC1
            adc #hi(SEED_MAGIC2)
            sta b1
            rts

; Generate next random number, returned in a
next:
b1 = _+1
            lda #31
            asl
a1 = _+1
            eor #53
            sta b1
            adc a1
            sta a1
            rts
