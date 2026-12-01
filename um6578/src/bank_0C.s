; BANK_0C: ROM chunks $0C, $0D
.include "symbols.inc"
.include "globals.inc"
.segment "BANK_0C"

; ROM chunk $0C  file offset $0C010-$0D00F  mapped at $8000-$8FFF
; switchable 4K bank (paged into $8000-$9FFF through $4040/$4041)
; coverage: 0 code bytes (0 seen executing), 0 data bytes read, 4096 gfx, 0 never touched

	.incbin "gfx/bank_0C.bin", $0000, $1000          ; $8000-$8FFF gfx

; ROM chunk $0D  file offset $0D010-$0E00F  mapped at $9000-$9FFF
; switchable 4K bank (paged into $8000-$9FFF through $4040/$4041)
; coverage: 0 code bytes (0 seen executing), 0 data bytes read, 4096 gfx, 0 never touched

	.incbin "gfx/bank_0D.bin", $0000, $1000          ; $9000-$9FFF gfx

