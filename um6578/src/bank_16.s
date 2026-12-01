; BANK_16: ROM chunks $16, $17
.include "symbols.inc"
.include "globals.inc"
.segment "BANK_16"

; ROM chunk $16  file offset $16010-$1700F  mapped at $8000-$8FFF
; switchable 4K bank (paged into $8000-$9FFF through $4040/$4041)
; coverage: 0 code bytes (0 seen executing), 0 data bytes read, 4096 gfx, 0 never touched

	.incbin "gfx/bank_16.bin", $0000, $1000          ; $8000-$8FFF gfx

; ROM chunk $17  file offset $17010-$1800F  mapped at $9000-$9FFF
; switchable 4K bank (paged into $8000-$9FFF through $4040/$4041)
; coverage: 0 code bytes (0 seen executing), 0 data bytes read, 4096 gfx, 0 never touched

	.incbin "gfx/bank_17.bin", $0000, $1000          ; $9000-$9FFF gfx

