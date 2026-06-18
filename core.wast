(module

  (memory 2)

  (func $cstr2len (param $cstr i32) (result i32)
    (local $len i32)
    (local $ptr i32)

    i32.const 0
    local.set $len

    local.get $cstr
    local.set $ptr

    loop
      local.get $ptr
      i32.load8_u
      i32.eqz
      if
        local.get $len
        return
      end

      local.get $len
      i32.const 1
      i32.add
      local.set $len

      local.get $ptr
      i32.const 1
      i32.add
      local.set $ptr

      br 0
    end

    unreachable
  )

  (func $t0a (export "t0a_cstr2len_empty") (result i32)
    i32.const 0x0001_0000
    i32.const 0
    i32.store

    i32.const 0x0001_0000
    call $cstr2len
    i32.const 0
    i32.ne
    if
      i32.const 1
      return
    end

    i32.const 0
  )

  (func $t0b (export "t0b_cstr2len_single") (result i32)
    i32.const 0x0001_0000
    i32.const 0x31
    i32.store8 offset=0

    i32.const 0x0001_0000
    i32.const 0
    i32.store8 offset=1

    i32.const 0x0001_0000
    call $cstr2len
    i32.const 1
    i32.ne
    if
      i32.const 1
      return
    end

    i32.const 0
  )

  (func $t0c (export "t0c_cstr2len_multi") (result i32)
    i32.const 0x0001_0000
    i64.const 0x0037_3635_3433_3231
    i64.store

    i32.const 0x0001_0000
    call $cstr2len
    i32.const 7
    i32.ne
    if
      i32.const 1
      return
    end

    i32.const 0
  )

  (func $i32min (export "i32min") (param $x i32) (param $y i32) (result i32)
    local.get $x
    local.get $y
    local.get $x
    local.get $y
    i32.lt_s
    select
  )

  (func $i32max (export "i32max") (param $x i32) (param $y i32) (result i32)
    local.get $x
    local.get $y
    local.get $x
    local.get $y
    i32.gt_s
    select
  )

  (func $i32clamp (export "i32clamp")
    (param $i i32)
    (param $lbi i32)
    (param $ubi i32)
    
    (result i32)

    local.get $i
    local.get $lbi
    call $i32max
    local.get $ubi
    call $i32min
  )

)

(assert_return (invoke "t0a_cstr2len_empty") (i32.const 0))
(assert_return (invoke "t0b_cstr2len_single") (i32.const 0))
(assert_return (invoke "t0c_cstr2len_multi") (i32.const 0))

(assert_return (invoke "i32min" (i32.const 0) (i32.const 0)) (i32.const 0))
(assert_return (invoke "i32min" (i32.const 0) (i32.const 1)) (i32.const 0))
(assert_return (invoke "i32min" (i32.const 0) (i32.const -1)) (i32.const -1))
(assert_return (invoke "i32min" (i32.const 2) (i32.const 1)) (i32.const 1))
(assert_return (invoke "i32min" (i32.const 333) (i32.const 634)) (i32.const 333))

(assert_return (invoke "i32max" (i32.const 333) (i32.const 634)) (i32.const 634))
(assert_return (invoke "i32max" (i32.const 3776) (i32.const 634)) (i32.const 3776))
(assert_return (invoke "i32max" (i32.const -3776) (i32.const 634)) (i32.const 634))
(assert_return (invoke "i32max" (i32.const -3776) (i32.const -42)) (i32.const -42))

(assert_return (invoke "i32clamp"
   (i32.const -3776) (i32.const 0) (i32.const 76)) (i32.const 0))
(assert_return (invoke "i32clamp"
   (i32.const 3776) (i32.const 0) (i32.const 76)) (i32.const 76))
