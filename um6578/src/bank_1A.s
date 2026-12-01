; BANK_1A: ROM chunks $1A, $1B
.include "symbols.inc"
.include "globals.inc"
.segment "BANK_1A"

; ROM chunk $1A  file offset $1A010-$1B00F  mapped at $8000-$8FFF
; unused padding
; coverage: 0 code bytes (0 seen executing), 0 data bytes read, 0 gfx, 4096 never touched

; empty (fill byte $00)
	.res $1000, $00                              ; $8000

; ROM chunk $1B  file offset $1B010-$1C00F  mapped at $9000-$9FFF
; unused padding
; coverage: 0 code bytes (0 seen executing), 0 data bytes read, 0 gfx, 4096 never touched

; empty (fill byte $00)
	.res $1000, $00                              ; $9000

