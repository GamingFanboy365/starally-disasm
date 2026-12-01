; BANK_14: ROM chunks $14, $15
.include "symbols.inc"
.include "globals.inc"
.segment "BANK_14"

; ROM chunk $14  file offset $14010-$1500F  mapped at $8000-$8FFF
; switchable 4K bank (paged into $8000-$9FFF through $4040/$4041)
; coverage: 0 code bytes (0 seen executing), 0 data bytes read, 4065 gfx, 31 never touched

	.incbin "gfx/bank_14.bin", $0000, $0FE1          ; $8000-$8FE0 gfx
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8FE1 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8FF1 unread

; ROM chunk $15  file offset $15010-$1600F  mapped at $9000-$9FFF
; switchable 4K bank (paged into $8000-$9FFF through $4040/$4041)
; coverage: 0 code bytes (0 seen executing), 0 data bytes read, 4096 gfx, 0 never touched

	.incbin "gfx/bank_15.bin", $0000, $1000          ; $9000-$9FFF gfx

