;; Hand-assembled to struct_field_array_new_default.wasm, see the note in
;; CMakeLists.txt. An array can't be set as a struct field in a constant
;; expression, so loading fails
(module
  (type $arr (array (mut i32)))
  (type $s (struct (field (ref null $arr))))
  (global (ref null $s) (struct.new $s (array.new_default $arr (i32.const 3))))
)
