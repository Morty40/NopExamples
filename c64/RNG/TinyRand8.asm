; TinyRand8.asm
; Pseudo random number generator
; (c) Morten Perriard 2026

; AX+ Tinyrand8
; https://codebase64.net/doku.php?id=base:ax_tinyrand8
; A fast 8-bit random generator with an internal 16bit state. It goes through
; 59748 states before repeating, and every seed starts on that same cycle
; b1 = (b1 << 1) ^ a1, a1 = a1 + b1 + carry, and a1 is the random number

; Cycles: next takes 24 cycles, 30 with the jsr. seed takes 31
; Bytes: 33 in all, seed 18 and next 15. The 2 bytes of state are operands in next
; Quality: good for its size. Every value comes 213 to 246 times per period, the
; bits are balanced, and a number says little about the next one (correlation -0.02).
; The weak spot is just after seeding: seeds 0-255 give only 60 different first
; numbers, and seeds next to each other often start alike. Call next a few times
; after seed if the first numbers matter

; constants 217 and 21263 have been derived by simulation
SEED_MAGIC1 = 217
SEED_MAGIC2 = 21263

            .optional           ; only assembled if seed or next is used

; Seed the RNG with value in a
seed:
            pha
            and #SEED_MAGIC1        ; the bits of SEED_MAGIC1 go to a1
            clc
            adc #lo(SEED_MAGIC2)
            sta a1                  ; a1 = (value & 217) + $0f
            pla
            and #255-SEED_MAGIC1    ; the other bits go to b1
            adc #hi(SEED_MAGIC2)    ; no carry from a1, as 217 + $0f < 256
            sta b1                  ; b1 = (value & 38) + $53
            rts

; Generate next random number, returned in a
next:
b1 = _+1
            lda #31         ; the state is in the operands: b1 here, a1 below
            asl             ; carry = bit 7 of b1
a1 = _+1
            eor #53
            sta b1          ; b1 = (b1 << 1) ^ a1
            adc a1
            sta a1          ; a1 = a1 + b1 + carry
            rts

            .end
