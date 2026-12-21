;; Hand-assembled to struct_field_abstract_ref.wasm, see the note in
;; CMakeLists.txt. Reference fields of a struct, initialized in a global and
;; in an active table element segment
(module
  (type $f (func (result i32)))
  (type $get (func (param i32) (result i32)))
  (type $inner (sub (struct (field i32))))
  (type $sub (sub $inner (struct (field i32) (field i32))))
  (type $arr (array (mut i32)))
  (type $s (struct
    (field i64)
    (field structref)
    (field (ref struct))
    (field funcref)
    (field (ref func))
    (field arrayref)
    (field nullref)
    (field nullfuncref)
    (field (ref null $f))
    (field (ref null $inner))
    (field i31ref)
    (field (ref null $inner))
    (field (ref null $arr))
    (field (ref null $inner))
    (field structref)))

  (table 1 (ref null $s))

  (global $g (ref $s)
    (struct.new $s
      (i64.const 0x41414141)
      (ref.null struct)
      (struct.new $inner (i32.const 7))
      (ref.null func)
      (ref.func $f42)
      (ref.null array)
      (ref.null none)
      (ref.null nofunc)
      (ref.null $f)
      (struct.new $inner (i32.const 5))
      (ref.i31 (i32.const 8))
      (ref.null $inner)
      (ref.null $arr)
      (struct.new_default $sub)
      (struct.new_default $inner)))

  (elem (table 0) (i32.const 0) (ref null $s)
    (item
      (struct.new $s
        (i64.const 0x41414141)
        (ref.null struct)
        (struct.new $inner (i32.const 7))
        (ref.null func)
        (ref.func $f42)
        (ref.null array)
        (ref.null none)
        (ref.null nofunc)
        (ref.null $f)
        (struct.new $inner (i32.const 5))
        (ref.i31 (i32.const 8))
        (ref.null $inner)
        (ref.null $arr)
        (struct.new_default $sub)
        (struct.new_default $inner))))

  (func $f42 (type $f) (i32.const 42))

  ;; the struct of the global if the param is 0, else of the table
  (func $s (param i32) (result (ref $s))
    (if (result (ref $s)) (local.get 0)
      (then (ref.as_non_null (table.get 0 (i32.const 0))))
      (else (global.get $g))))

  ;; 8: fields 1, 3, 5, 6, 7, 8, 11 and 12 are null
  (func (export "null_count") (type $get)
    (ref.is_null (struct.get $s 1 (call $s (local.get 0))))
    (ref.is_null (struct.get $s 3 (call $s (local.get 0))))
    i32.add
    (ref.is_null (struct.get $s 5 (call $s (local.get 0))))
    i32.add
    (ref.is_null (struct.get $s 6 (call $s (local.get 0))))
    i32.add
    (ref.is_null (struct.get $s 7 (call $s (local.get 0))))
    i32.add
    (ref.is_null (struct.get $s 8 (call $s (local.get 0))))
    i32.add
    (ref.is_null (struct.get $s 11 (call $s (local.get 0))))
    i32.add
    (ref.is_null (struct.get $s 12 (call $s (local.get 0))))
    i32.add)

  ;; 7
  (func (export "struct_field") (type $get)
    (struct.get $inner 0
      (ref.cast (ref $inner) (struct.get $s 2 (call $s (local.get 0))))))

  ;; 42
  (func (export "func_field") (type $get)
    (call_ref $f
      (ref.cast (ref $f) (struct.get $s 4 (call $s (local.get 0))))))

  ;; 5
  (func (export "concrete_field") (type $get)
    (struct.get $inner 0 (struct.get $s 9 (call $s (local.get 0)))))

  ;; 8
  (func (export "i31_field") (type $get)
    (i31.get_s (struct.get $s 10 (call $s (local.get 0)))))

  ;; 2: field 13 is a $sub and field 14 is an $inner
  (func (export "default_fields") (type $get)
    (i32.add
      (ref.test (ref $sub) (struct.get $s 13 (call $s (local.get 0))))
      (ref.test (ref $inner) (struct.get $s 14 (call $s (local.get 0))))))
)
