"""Unit tests for the random number generators: TinyRand8.asm, Galois8.asm and XorShift16.asm."""

import os
import tempfile
import unittest

import nopa
from py65.devices.mpu6502 import MPU

HERE = os.path.dirname(os.path.abspath(__file__))


# --- Python reference implementations ----------------------------------------

class TinyRand8:
    """AX+ Tinyrand8: b1 = (b1 << 1) ^ a1, a1 = a1 + b1 + carry, and a1 is the random number."""
    SEED_MAGIC1 = 217
    SEED_MAGIC2 = 21263

    def seed(self, value):
        low = (value & self.SEED_MAGIC1) + (self.SEED_MAGIC2 & 0xff)
        self.a1 = low & 0xff
        self.b1 = ((value & (255 - self.SEED_MAGIC1)) + (self.SEED_MAGIC2 >> 8) + (low >> 8)) & 0xff

    def next(self):
        shifted = self.b1 << 1                              # asl, the carry is bit 8
        self.b1 = (shifted & 0xff) ^ self.a1
        self.a1 = (self.a1 + self.b1 + (shifted >> 8)) & 0xff
        return self.a1


class Galois8:
    """8-bit Galois LFSR: shift left, and eor FEEDBACK when a bit is shifted out. 0 and $80 are
    special cases, so all 256 values are in the cycle."""
    FEEDBACK = 0x1d

    def seed(self, value):
        self.state = value

    def next(self):
        if self.state == 0:
            self.state = self.FEEDBACK
        elif self.state & 0x80 and self.state != 0x80:
            self.state = ((self.state << 1) & 0xff) ^ self.FEEDBACK
        else:
            self.state = (self.state << 1) & 0xff
        return self.state


class XorShift16:
    """16-bit xorshift: x ^= x << 7, x ^= x >> 9, x ^= x << 8, and the high byte is the random
    number."""
    SEED_HIGH = 0xa5

    def seed(self, value):
        self.x = value | self.SEED_HIGH << 8

    def next(self):
        self.x ^= (self.x << 7) & 0xffff
        self.x ^= self.x >> 9
        self.x ^= (self.x << 8) & 0xffff
        return self.x >> 8


# --- 6502 simulation ---------------------------------------------------------

class Simulator:
    """An RNG's 6502 code, assembled with nopa and run in py65, with the same seed and next
    as the reference."""
    CALL = 0xfff0 # where a jsr to the routine is put, to call it

    # The RNG modules are .optional, so they are only assembled when used: the program the test
    # assembles imports one, as Main.asm does, and uses seed and next
    PROGRAM = """
            .import "{source}", "rng"
            .word rng.seed, rng.next
"""

    def __init__(self, source):
        with tempfile.TemporaryDirectory() as folder:
            program = os.path.join(folder, 'program.asm')
            with open(program, 'w') as f:
                f.write(self.PROGRAM.format(source=os.path.join(HERE, source)))
            context = nopa.assembleFile(program, target='c64')
        assert not context.errors, context.errors
        self.labels = context.symbols
        self.mpu = MPU()
        for address, value in context.memory.items():
            self.mpu.memory[address] = value

    def call(self, address, maxSteps=1000):
        """jsr to address, and run until it returns."""
        mpu = self.mpu
        mpu.memory[self.CALL:self.CALL + 3] = [0x20, address & 0xff, address >> 8]
        mpu.pc = self.CALL
        for _ in range(maxSteps):
            mpu.step()
            if mpu.pc == self.CALL + 3:
                return
        raise RuntimeError(f'no rts after {maxSteps} instructions from ${address:04x}')

    def seed(self, value):
        self.mpu.a = value
        self.call(self.labels['rng.seed'])

    def next(self):
        self.call(self.labels['rng.next'])
        return self.mpu.a


def numbers(rng, value, count):
    """The first count random numbers from rng after seeding with value."""
    rng.seed(value)
    return [rng.next() for _ in range(count)]


# --- Tests -------------------------------------------------------------------

class RngTests:
    """The tests for one RNG: its 6502 code in source against its reference implementation."""
    source = None
    reference = None

    @classmethod
    def setUpClass(cls):
        cls.simulator = Simulator(cls.source)

    def testEverySeed(self):
        for value in range(256):
            with self.subTest(seed=value):
                self.assertEqual(numbers(self.simulator, value, 32), numbers(self.reference(), value, 32))

    def testLongRun(self):
        self.assertEqual(numbers(self.simulator, 42, 2000), numbers(self.reference(), 42, 2000))


class TestTinyRand8(RngTests, unittest.TestCase):
    source = 'TinyRand8.asm'
    reference = TinyRand8


class TestGalois8(RngTests, unittest.TestCase):
    source = 'Galois8.asm'
    reference = Galois8


class TestXorShift16(RngTests, unittest.TestCase):
    source = 'XorShift16.asm'
    reference = XorShift16


if __name__ == '__main__':
    unittest.main()
