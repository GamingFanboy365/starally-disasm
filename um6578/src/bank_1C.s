; BANK_1C: ROM chunks $1C, $1D
.include "symbols.inc"
.include "globals.inc"
.segment "BANK_1C"

; ROM chunk $1C  file offset $1C010-$1D00F  mapped at $8000-$8FFF
; unused padding
; coverage: 0 code bytes (0 seen executing), 0 data bytes read, 0 gfx, 4096 never touched

; empty (fill byte $00)
	.res $1000, $00                              ; $8000

; ROM chunk $1D  file offset $1D010-$1E00F  mapped at $9000-$9FFF
; unused padding
; coverage: 0 code bytes (0 seen executing), 0 data bytes read, 0 gfx, 4096 never touched

; empty (fill byte $00)
	.res $1000, $00                              ; $9000

