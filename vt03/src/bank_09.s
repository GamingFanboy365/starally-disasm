; BANK_09: ROM chunks $09
.include "symbols.inc"
.include "globals.inc"
.segment "BANK_09"

; ROM chunk $09  file offset $12010-$1400F  mapped at $8000-$9FFF
; switchable 8K bank ($8000-$9FFF through $4107)
; coverage: 0 code bytes (0 seen executing), 0 data bytes read, 8003 gfx, 189 never touched

	.incbin "gfx/bank_09.bin", $0000, $07A0          ; $8000-$879F gfx
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00        ; $87A0 unread
	.byte $00                                                     ; $87AA gfx
	.byte $00, $00, $00, $00, $00, $00, $00                       ; $87AB unread
	.byte $00                                                     ; $87B2 gfx
	.byte $00, $00, $00, $00, $00, $00, $00                       ; $87B3 unread
	.byte $00                                                     ; $87BA gfx
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $87BB unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $87CB unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $87DB unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $87EB unread
	.byte $00, $00, $00, $00, $00                                 ; $87FB unread
	.incbin "gfx/bank_09.bin", $0800, $07E0          ; $8800-$8FDF gfx
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8FE0 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8FF0 unread
	.incbin "gfx/bank_09.bin", $1000, $07C0          ; $9000-$97BF gfx
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $97C0 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $97D0 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $97E0 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $97F0 unread
	.incbin "gfx/bank_09.bin", $1800, $0800          ; $9800-$9FFF gfx

