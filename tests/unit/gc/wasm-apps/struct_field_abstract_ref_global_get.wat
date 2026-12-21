;; Hand-assembled to struct_field_abstract_ref_global_get.wasm, see the note
;; in CMakeLists.txt. The type of the global.get operand is lost when the
;; init expression is loaded, so the structref field cannot be built and
;; loading fails
(module
  (type $inner (struct (field i32)))
  (type $s (struct (field structref)))
  (global $g0 (ref null $inner) (struct.new $inner (i32.const 1)))
  (global $g1 (ref $s) (struct.new $s (global.get $g0)))
)
