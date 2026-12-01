; iNES / NES 2.0 header
.segment "HEADER"
	.byte "NES", $1A
	.byte $10, $00, $00, $0B, $F1, $00, $07, $00, $00, $07, $00, $01
; NES 2.0, mapper 256 submapper 15 (V.R. Technology OneBus, VT03 console type), 256K PRG-ROM
