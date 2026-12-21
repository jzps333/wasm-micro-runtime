;; Hand-assembled to struct_field_i31_global_get.wasm, see the note in
;; CMakeLists.txt. Only the index of the global.get operand of ref.i31 is
;; kept when the init expression is loaded, so the i31ref field cannot be
;; built and loading fails
(module
  (type $s (struct (field i31ref)))
  (global $g0 i32 (i32.const 42))
  (global $g1 (ref $s) (struct.new $s (ref.i31 (global.get $g0))))
)
