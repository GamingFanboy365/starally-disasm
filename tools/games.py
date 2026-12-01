"""Per-version memory-map knowledge used by disasm.py."""


class UM6578:
    DIR = 'um6578'
    ROM = 'starally_um6578.nes'
    SHA1 = 'f92ba1fb15f819e8676d2e1a02bc19234da85716'
    HEADER_NOTE = 'NES 2.0, mapper 405 (UMC UM6578), 128K PRG-ROM, 32K CHR-RAM'
    CHUNK = 0x1000                  # the UM6578 banks PRG in 4K units ($4040-$4047)
    # $C000-$FFFF is the fixed engine. ROM $02000-$03FFF is also visible at $A000-$BFFF, but the
    # game only ever uses it paged into $8000 (it is the sound driver's 8K bank, assembled for $8000).
    FIXED = [4, 5, 6, 7]
    FORCE_BASE = {2: 0x8000, 3: 0x9000, 4: 0xC000, 5: 0xD000, 6: 0xE000, 7: 0xF000}
    CHR_CHUNKS = set()
    PRG_AT_6000 = False
    # what a data byte is, judged by the address of the instruction that read it
    READERS = {
        'metasprite': lambda pc: 0xF7D0 <= pc <= 0xF896,
        'msptrs': lambda pc: pc in (0x8A38, 0x8A3D),
        'palette': lambda pc: pc == 0xF9F3,
        'script': lambda pc: pc == 0xC857 or 0xC8CB <= pc < 0xD1EE,
        'map': lambda pc: pc == 0xC2C8,
        'dmalist': lambda pc: 0xFA38 <= pc <= 0xFABC,
    }
    POINTER_LISTS = {'msptrs': 'ms'}       # tables of pointers -> label prefix for their targets

    @staticmethod
    def GROUPS(d):
        # 8K pairs paged together at $8000/$9000, and the fixed $A000-$FFFF block
        return [[c, c + 1] for c in range(0, 4, 2)] + [[c, c + 1] for c in range(8, 32, 2)] + [[4, 5, 6, 7]]

    @staticmethod
    def decode_op(b):
        return b

    @staticmethod
    def default_base(c):
        return 0x8000 + (c & 7) * 0x1000 if c < 8 else 0x8000 + (c & 1) * 0x1000

    @staticmethod
    def companions(c):
        return [c ^ 1]

    @staticmethod
    def vector_offset(d):
        return 7 * 0x1000 + 0xFFA

    @staticmethod
    def static_target_ok(d, o, t):
        return True

    @staticmethod
    def jsr_no_return(d, o):
        return False

    @staticmethod
    def is_rom_write_register(t):
        return False

    @staticmethod
    def word_ram(a):
        # allow 'name+1' for the high byte of a 16-bit variable, but never for I/O registers
        return a < 0x2000 or 0x6000 <= a < 0x8000

    @staticmethod
    def chunk_note(d, c):
        if c in UM6578.FIXED:
            return 'fixed engine bank (4K slot $%X000 is never switched)' % (0x8 + c)
        if c in (2, 3):
            return 'sound driver bank: paged into $8000-$9FFF (also visible, unused, at $A000-$BFFF)'
        if d.kind[c] == 'fill':
            return 'unused padding'
        return 'switchable 4K bank (paged into $8000-$9FFF through $4040/$4041)'


class VT03:
    DIR = 'vt03'
    ROM = 'starally_vt03.nes'
    SHA1 = 'd7254b0614f790a9a4799c12bed2fb0ef443d774'
    HEADER_NOTE = 'NES 2.0, mapper 256 submapper 15 (V.R. Technology OneBus, VT03 console type), 256K PRG-ROM'
    CHUNK = 0x2000                  # OneBus banks PRG in 8K units ($4107-$410A)
    FIXED = [0x1E, 0x1F]            # $C000-$FFFF: the last 16K is never switched ($4109 unused, $E000 hard-wired)
    FORCE_BASE = {0x1E: 0xC000, 0x1F: 0xE000}
    CHR_CHUNKS = set()
    PRG_AT_6000 = False
    READERS = {}
    POINTER_LISTS = {}

    @staticmethod
    def GROUPS(d):
        return [[0x1E, 0x1F]] if d.base[0x1E] == 0xC000 else []

    @staticmethod
    def decode_op(b):
        # Jungletac (submapper 15): every opcode fetch has data bits 5 and 6 swapped.
        # Operand bytes and data reads are not affected. The swap is its own inverse.
        return b & 0x9F | (b & 0x20) << 1 | (b & 0x40) >> 1

    @staticmethod
    def default_base(c):
        return 0x8000

    @staticmethod
    def companions(c):
        return []

    @staticmethod
    def vector_offset(d):
        return 0x1F * 0x2000 + 0x1FFA

    @staticmethod
    def static_target_ok(d, o, t):
        return True

    @staticmethod
    def jsr_no_return(d, o):
        return False

    @staticmethod
    def is_rom_write_register(t):
        return False

    @staticmethod
    def word_ram(a):
        # allow 'name+1' for the high byte of a 16-bit variable, but never for I/O registers
        return a < 0x2000 or 0x6000 <= a < 0x8000

    @staticmethod
    def chunk_note(d, c):
        if c in VT03.FIXED:
            return 'fixed bank'
        if d.kind[c] == 'chr':
            return 'graphics (fetched by the VT03 PPU straight from ROM)'
        if d.kind[c] == 'fill':
            return 'unused padding'
        return 'switchable 8K bank ($8000-$9FFF through $4107)'


GAMES = {'um6578': UM6578, 'vt03': VT03}
