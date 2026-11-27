"""The blit generator, for the C64 DTV's blitter."""


def blit(destination, sourceA, length, stepA=1, lineA=None, sourceB=None, operation=BLITTER_OPERATION_OR):
    """Start the blitter, and wait until it is done: destination = sourceA operation sourceB, where
    sourceB is 0 if not given. stepA is in bytes, 0 to read the same byte again, and lineA is
    (bytes, step), to step to the next line of source A after that many bytes."""
    lineLengthA, moduloA = (lineA[0] - 1, lineA[1]) if lineA else (0xffff, 0)
    write = BLITTER_WRITE_SOURCE_B_ZERO if sourceB is None else 0
    control = BLITTER_CONTROL_START | BLITTER_CONTROL_SOURCE_A_FORWARD | BLITTER_CONTROL_SOURCE_B_FORWARD | BLITTER_CONTROL_DESTINATION_FORWARD
    registers = [
        (BLITTER_SOURCE_A_LO,                sourceA,         3),
        (BLITTER_SOURCE_A_MODULO_LO,         moduloA,         2),
        (BLITTER_SOURCE_A_LINE_LENGTH_LO,    lineLengthA,     2),
        (BLITTER_SOURCE_A_STEP,              int(stepA * 16), 1), # in 16ths of a byte
        (BLITTER_SOURCE_B_LO,                sourceB or 0,    3),
        (BLITTER_SOURCE_B_LINE_LENGTH_LO,    0xffff,          2),
        (BLITTER_SOURCE_B_STEP,              0x10,            1),
        (BLITTER_DESTINATION_LO,             destination,     3),
        (BLITTER_DESTINATION_LINE_LENGTH_LO, 0xffff,          2),
        (BLITTER_DESTINATION_STEP,           0x10,            1),
        (BLITTER_LENGTH_LO,                  length,          2),
        (BLITTER_WRITE,                      write,           1),
        (BLITTER_OPERATION,                  operation,       1),
        (BLITTER_CONTROL,                    control,         1)]
    code, a = '', None
    for address, value, size in registers:
        for i in range(size): # low byte first
            byte = (value >> 8*i) & 0xff
            if byte != a: # lda only when the value changes
                code += f'lda #{byte}\n'
                a = byte
            code += f'sta {address + i}\n'
    return code + """
_wait:      lda BLITTER_STATUS
            and #BLITTER_STATUS_BUSY
            bne _wait
    """
