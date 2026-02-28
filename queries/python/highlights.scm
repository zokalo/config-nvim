; extends
; Type annotation identifiers only (str, int, List, Optional, etc.) - NOT class names
; Priority 200 overrides default @type for these nodes
(type
  (identifier) @type.annotation
  (#set! "priority" 200))

(type
  (subscript
    (identifier) @type.annotation)
  (#set! "priority" 200))

; Dunder/magic methods (__init__, __str__, etc.)
(
  (function_definition
    name: (identifier) @function.magic)
  (#lua-match? @function.magic "^__[a-zA-Z0-9_]*__$")
  (#set! "priority" 200)
)
