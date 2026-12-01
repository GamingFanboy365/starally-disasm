; BANK_18: ROM chunks $18, $19
.include "symbols.inc"
.include "globals.inc"
.segment "BANK_18"

; ROM chunk $18  file offset $18010-$1900F  mapped at $8000-$8FFF
; unused padding
; coverage: 0 code bytes (0 seen executing), 0 data bytes read, 0 gfx, 4096 never touched

; empty (fill byte $00)
	.res $1000, $00                              ; $8000

; ROM chunk $19  file offset $19010-$1A00F  mapped at $9000-$9FFF
; unused padding
; coverage: 0 code bytes (0 seen executing), 0 data bytes read, 0 gfx, 4096 never touched

; empty (fill byte $00)
	.res $1000, $00                              ; $9000

