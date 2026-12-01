; iNES / NES 2.0 header
.segment "HEADER"
	.byte "NES", $1A
	.byte $08, $00, $50, $9B, $01, $00, $00, $09, $00, $0B, $00, $01
; NES 2.0, mapper 405 (UMC UM6578), 128K PRG-ROM, 32K CHR-RAM
