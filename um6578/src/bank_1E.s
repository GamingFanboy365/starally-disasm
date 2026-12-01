; BANK_1E: ROM chunks $1E, $1F
.include "symbols.inc"
.include "globals.inc"
.segment "BANK_1E"

; ROM chunk $1E  file offset $1E010-$1F00F  mapped at $8000-$8FFF
; unused padding
; coverage: 0 code bytes (0 seen executing), 0 data bytes read, 0 gfx, 4096 never touched

; empty (fill byte $00)
	.res $1000, $00                              ; $8000

; ROM chunk $1F  file offset $1F010-$2000F  mapped at $9000-$9FFF
; unused padding
; coverage: 0 code bytes (0 seen executing), 0 data bytes read, 0 gfx, 4096 never touched

; empty (fill byte $00)
	.res $1000, $00                              ; $9000

