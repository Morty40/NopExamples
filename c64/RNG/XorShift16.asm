; XorShift16.asm
; Pseudo random number generator
; (c) Morten Perriard 2026

; 16-bit xorshift, by John Metcalf, after George Marsaglia's "Xorshift RNGs" (2003)
; x ^= x << 7, x ^= x >> 9, x ^= x << 8
; A fast 8-bit random generator with an internal 16bit state. It goes through
; all 65535 states but 0 before repeating, so the state must never be 0

; Cycles: next takes 44 cycles, 50 with the jsr, and 36 with the state in zero page.
; seed takes 16
; Bytes: 39 in all, seed 9, next 28 and the 2 bytes of state
; Quality: good. Every value comes 255 or 256 times per period, the bits are
; balanced, and a number says nothing about the next one (correlation 0.00).
; Only half of the 65536 possible pairs of numbers occur, though, and seeds 0-255
; give 128 different first numbers, all 256 from the second number on

; the high byte of the state after seeding, not 0, so the state can't be 0
SEED_HIGH = $a5

            .optional           ; only assembled if seed or next is used

; Seed the RNG with value in a
seed:
            sta stateLo
            lda #SEED_HIGH
            sta stateHi
            rts

; Generate next random number, returned in a
next:
            lda stateHi
            lsr             ; carry = bit 8 of x
            lda stateLo
            ror             ; a = (x >> 1) & 255, the high byte of x << 7
            eor stateHi
            sta stateHi     ; high byte of x ^= x << 7 done
            ror             ; a = the low byte of x << 7, and x >> 9
            eor stateLo
            sta stateLo     ; low byte of x ^= x << 7, and x ^= x >> 9 done
            eor stateHi
            sta stateHi     ; x ^= x << 8 done
            rts

; the state, x, not 0
stateLo:    .byte 1
stateHi:    .byte SEED_HIGH

            .end
