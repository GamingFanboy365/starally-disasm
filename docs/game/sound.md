<!-- written from the disassembly; names refer to um6578/symbols.txt -->
# Star Ally (UM6578) sound driver: ROM $02000-$03FFF, run at $8000-$9FFF

The game requests a sound by writing `sound_request` ($18CD). `SoundUpdate` runs once a frame:
- $FF: nothing new.
- $FE: clear all channels and run `SilenceApu`.
- any other value: `StartRequestedSound` maps it through `SoundRequestTable` ($8FF8, which carries on into $9000-$9027), calls `PlaySound`, and sets the request back to $FF.

After that, `TickChannels` ticks channels 0-5.

## Channels

| x | data format | APU target (`ChannelRegOffsetTable`) | notes |
|---|---|---|---|
| 0 | music | SQ1 | its register writes are skipped while channel 4 is active (`ChannelRegisterOffset` sets carry) |
| 1 | music | SQ2 | |
| 2 | music | TRI | volume = linear counter, `TriangleNoteStart`, decay every 16 frames |
| 3 | drum track | (DMC / triggers noise sounds) | `ParseDrumData` |
| 4 | sfx (register) | SQ1 | when it ends, `ChannelEndHandlers` calls `RestoreSq1Registers` for channel 0 |
| 5 | sfx (register) | NOISE | |

## Sound numbers and headers

`SoundHeaderTable` ($9028) holds 2-byte pointers. Each header is `count-1`, followed by `count` entries of `channel, ptr lo, ptr hi`.
- 1-5: noise drum sounds (headers at $8D8D, data at $8FDB-$8FF7).
- $06-$25: sound effects.
- $28-$2D: music. A sound number of $28 or higher calls `StopChannels` first.
- $37 and up: DMC samples (`PlayDmcSound`, sample = n-$35, table `DmcSample*` at $8F6B with 4 bytes each: freq, raw, start, length).

Priority: a sound takes a channel only if its number is >= the number already on that channel (`snd_channel_sound`, $1807,x).

The first data byte decides the format. If it is below $10, or the channel is 4, `snd_channel_flags` bit0 is set and the channel uses the sfx (register) format.

## Music format (`ParseMusicData`, channels 0-2)

| byte | meaning |
|---|---|
| `$00-$BF` | note. Hi nibble = pitch 0-11 (C..B). Lo nibble = length multiplier (0 = 1x) of `snd_length_unit`. |
| `$Cn` | rest of length n (vol $30 / TRI off, flag bit6). |
| `$Dn a b c` | instrument. length unit = n. a = duty bits (hi) + volume (lo); on TRI, a = linear parameter and there are no b/c bytes. b = envelope id (b7 none, b6 sets `snd_fx_flags` b7). c = release rate (hi) and release fraction (lo, n/16 of the note). |
| `$E0-$E5` | octave (period >>= 5-n; 5 = lowest). |
| `$E6 n` | length unit |
| `$E7 n` | envelope id |
| `$E8 c` | release byte |
| `$E9 n` | duty (lo nibble 0) or alternate-duty config `snd_duty_switch`; 0 = off |
| `$EA n` | transpose (semitones, b7 = down) |
| `$EB n m` | vibrato (`Unref_02_8A78`): table n-$50, delay hi(m)*unit, depth lo(m); n=0 off |
| `$EC n` | echo: replays one of the last 4 periods (`snd_echo_*`) |
| `$ED n` / `$EF n` | detune (b7 add, else subtract) |
| `$EE n` | global speed divider |
| `$F0-$FA` | volume attenuation n |
| `$FB` | loop start |
| `$FC` | clear the subroutine flag |
| `$FD lo hi` | call; a later `$FD` returns |
| `$FE nn` | loop back to `$FB` nn times |
| `$FE $FF lo hi` | jump |
| `$FF` | end of channel (`ChannelEndHandlers`) |

Pitch comes from `NotePeriodTable` ($8D5D): 24 periods, C2 = $06AE. A negative transpose uses `NotePeriodTableLowOctave` ($8D45). The result is shifted right by (5 - octave), then detune and vibrato are applied.

## Volume envelope (squares)

`snd_channel_flags` bits 1-2 select the phase; dispatch is through `EnvelopePhaseHandlers`:
- 0, `EnvelopeStep`: walks the `EnvelopePtrTable` ($8DA1) entry. Each byte holds `hold frames (hi), volume (lo)`. Control bytes: `$FB` loop mark, `$FE nn` loop, `$FF` end, which goes to sustain.
- 2: linear decay. Used for instruments without an envelope (`NoteStartNoEnvelope`).
- 4: sustain until the release point, computed by `CheckNoteRelease` / `ComputeReleasePoint`.
- 6, `EnvelopeReleasePhase`: the envelope continues, with `snd_release_atten` incremented every `snd_release_rate` frames. Alternatively a fixed release volume comes from `snd_duty_switch` b2-3.

The volume written is the envelope value minus `snd_vol_attenuation` (minimum 1), ORed with `snd_duty`. `WriteChannelVolume` ($8285) does this volume write. The vibrato tables share `EnvelopePtrTable` and use the same control bytes (`Unref_02_83DC`).

## Sfx (register) format (`ParseSfxData`, channels 4-5 and noise drums)

| byte | meaning |
|---|---|
| `$0n ctl [sweep]` | length unit = n. On squares: ctl -> duty/vol bits, sweep -> SQx_SWEEP ($88 = off -> $7F). On TRI: ctl -> TRI_LINEAR. On noise: ctl is not consumed (vol bits are $30). |
| `$VP [lo]` | volume V. P = period hi; lo is present if the byte is nonzero. On noise: P = noise period, with no lo byte. |
| `$FB-$FF` | same control commands as music |

## Drum track (`ParseDrumData`, channel 3)

| byte | meaning |
|---|---|
| `$Dn` | length unit |
| `$En` | select DMC kit (`snd_drum_kit_offset` 3/$0F/$1B) |
| `$FB-$FF` | control |
| any other byte | hi nibble = drum and lo nibble = length (`Unref_02_850C`): $F stops DMC, $C rests, anything else goes through `DrumSoundTable` -> noise sound 1-5 (`PlayDrumSound`) or DMC sample |

## Unused / never executed

`SetSoundPause` ($80F5, silence / restore) and `Unref_02_8141` form a pause and frame-divider front end that nothing calls. `snd_pause_flag` ($1869) is never written.

Much of the envelope release, vibrato, echo, detune and drum code is never reached by the shipped data, according to the coverage notes.

`SoundIdCheckStub` ($8D08) computes y/A values that its callers throw away.
