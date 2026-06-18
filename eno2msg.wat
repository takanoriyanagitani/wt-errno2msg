(module

  (import "wasi_snapshot_preview1" "proc_exit" (func $proc_exit (param i32)))

  (import "wasi_snapshot_preview1" "fd_write"
    (func $fd_write (param i32 i32 i32 i32) (result i32)))

  (import "wasi_snapshot_preview1" "fd_read"
    (func $fd_read (param i32 i32 i32 i32) (result i32)))

  (global $STDIN i32 (i32.const 0))
  (global $STDOUT i32 (i32.const 1))
  (global $STDERR i32 (i32.const 2))

  (global $FD_READ_IOVEC_PTR i32 (i32.const 0x0001_0000))
  (global $FD_READ_IOBUF_PTR i32 (i32.const 0x0002_0000))
  (global $FD_READ_BREAD_PTR i32 (i32.const 0x0003_0000))

  (global $FD_WRIT_IOVEC_PTR i32 (i32.const 0x0004_0000))
  (global $FD_WRIT_IOBUF_PTR i32 (i32.const 0x0005_0000))
  (global $FD_WRIT_BWRIT_PTR i32 (i32.const 0x0006_0000))

  (global $ERRNO_BASE i32 (i32.const 0x0007_0000))

  (global $ENO_MIN i32 (i32.const 0))
  (global $ENO_MAX i32 (i32.const 76))

  (memory (export "memory") 8)

  (data (i32.const 0x0007_0000) "No error occurred. System call completed successfully.")
  (data (i32.const 0x0007_0100) "Argument list too long.")
  (data (i32.const 0x0007_0200) "Permission denied.")
  (data (i32.const 0x0007_0300) "Address in use.")
  (data (i32.const 0x0007_0400) "Address not available.")
  (data (i32.const 0x0007_0500) "Address family not supported.")
  (data (i32.const 0x0007_0600) "Resource unavailable, or operation would block.")
  (data (i32.const 0x0007_0700) "Connection already in progress.")
  (data (i32.const 0x0007_0800) "Bad file descriptor.")
  (data (i32.const 0x0007_0900) "Bad message.")
  (data (i32.const 0x0007_0A00) "Device or resource busy.")
  (data (i32.const 0x0007_0B00) "Operation canceled.")
  (data (i32.const 0x0007_0C00) "No child processes.")
  (data (i32.const 0x0007_0D00) "Connection aborted.")
  (data (i32.const 0x0007_0E00) "Connection refused.")
  (data (i32.const 0x0007_0F00) "Connection reset.")
  (data (i32.const 0x0007_1000) "Resource deadlock would occur.")
  (data (i32.const 0x0007_1100) "Destination address required.")
  (data (i32.const 0x0007_1200) "Mathematics argument out of domain of function.")
  (data (i32.const 0x0007_1300) "Reserved.")
  (data (i32.const 0x0007_1400) "File exists.")
  (data (i32.const 0x0007_1500) "Bad address.")
  (data (i32.const 0x0007_1600) "File too large.")
  (data (i32.const 0x0007_1700) "Host is unreachable.")
  (data (i32.const 0x0007_1800) "Identifier removed.")
  (data (i32.const 0x0007_1900) "Illegal byte sequence.")
  (data (i32.const 0x0007_1A00) "Operation in progress.")
  (data (i32.const 0x0007_1B00) "Interrupted function.")
  (data (i32.const 0x0007_1C00) "Invalid argument.")
  (data (i32.const 0x0007_1D00) "I/O error.")
  (data (i32.const 0x0007_1E00) "Socket is connected.")
  (data (i32.const 0x0007_1F00) "Is a directory.")
  (data (i32.const 0x0007_2000) "Too many levels of symbolic links.")
  (data (i32.const 0x0007_2100) "File descriptor value too large.")
  (data (i32.const 0x0007_2200) "Too many links.")
  (data (i32.const 0x0007_2300) "Message too large.")
  (data (i32.const 0x0007_2400) "Reserved.")
  (data (i32.const 0x0007_2500) "Filename too long.")
  (data (i32.const 0x0007_2600) "Network is down.")
  (data (i32.const 0x0007_2700) "Connection aborted by network.")
  (data (i32.const 0x0007_2800) "Network unreachable.")
  (data (i32.const 0x0007_2900) "Too many files open in system.")
  (data (i32.const 0x0007_2A00) "No buffer space available.")
  (data (i32.const 0x0007_2B00) "No such device.")
  (data (i32.const 0x0007_2C00) "No such file or directory.")
  (data (i32.const 0x0007_2D00) "Executable file format error.")
  (data (i32.const 0x0007_2E00) "No locks available.")
  (data (i32.const 0x0007_2F00) "Reserved.")
  (data (i32.const 0x0007_3000) "Not enough space.")
  (data (i32.const 0x0007_3100) "No message of the desired type.")
  (data (i32.const 0x0007_3200) "Protocol not available.")
  (data (i32.const 0x0007_3300) "No space left on device.")
  (data (i32.const 0x0007_3400) "Function not supported.")
  (data (i32.const 0x0007_3500) "The socket is not connected.")
  (data (i32.const 0x0007_3600) "Not a directory or a symbolic link to a directory.")
  (data (i32.const 0x0007_3700) "Directory not empty.")
  (data (i32.const 0x0007_3800) "State not recoverable.")
  (data (i32.const 0x0007_3900) "Not a socket.")
  (data (i32.const 0x0007_3A00) "Not supported, or operation not supported on socket.")
  (data (i32.const 0x0007_3B00) "Inappropriate I/O control operation.")
  (data (i32.const 0x0007_3C00) "No such device or address.")
  (data (i32.const 0x0007_3D00) "Value too large to be stored in data type.")
  (data (i32.const 0x0007_3E00) "Previous owner died.")
  (data (i32.const 0x0007_3F00) "Operation not permitted.")
  (data (i32.const 0x0007_4000) "Broken pipe.")
  (data (i32.const 0x0007_4100) "Protocol error.")
  (data (i32.const 0x0007_4200) "Protocol not supported.")
  (data (i32.const 0x0007_4300) "Protocol wrong type for socket.")
  (data (i32.const 0x0007_4400) "Result too large.")
  (data (i32.const 0x0007_4500) "Read-only file system.")
  (data (i32.const 0x0007_4600) "Invalid seek.")
  (data (i32.const 0x0007_4700) "No such process.")
  (data (i32.const 0x0007_4800) "Reserved.")
  (data (i32.const 0x0007_4900) "Connection timed out.")
  (data (i32.const 0x0007_4A00) "Text file busy.")
  (data (i32.const 0x0007_4B00) "Cross-device link.")
  (data (i32.const 0x0007_4C00) "Extension: Capabilities insufficient.")

  (func $fd2buf
    (param $fd i32)
    (param $iovec_ptr i32)
    (param $iobuf_ptr i32)
    (param $bread_ptr i32)

    (param $len i32)

    (result i32)

    local.get $iovec_ptr
    local.get $iobuf_ptr
    i32.store
    local.get $iovec_ptr
    local.get $len
    i32.store offset=4

    local.get $fd
    local.get $iovec_ptr
    i32.const 1 ;; single buffer
    local.get $bread_ptr
    call $fd_read
    i32.const 0
    i32.ne
    if
      i32.const 1
      call $proc_exit
    end

    local.get $bread_ptr
    i32.load
  )

  (func $fd2buf_full_or_eof
    (param $fd i32)
    (param $iovec_ptr i32)
    (param $iobuf_ptr i32)
    (param $bread_ptr i32)

    (param $len i32)

    (result i32)

    (local $cur_bytes_read i32)
    (local $tot_bytes_read i32)

    (local $bytes2read i32)

    (local $ptr i32)

    i32.const 0
    local.tee $cur_bytes_read
    local.set $tot_bytes_read

    loop
      local.get $tot_bytes_read
      local.get $len
      i32.eqz
      if
        local.get $len
        return
      end

      ;; compute the bytes to read
      local.get $len
      local.get $tot_bytes_read
      i32.sub
      local.set $bytes2read

      ;; compute the ptr
      local.get $iobuf_ptr
      local.get $tot_bytes_read
      i32.add
      local.set $ptr

      local.get $fd
      local.get $iovec_ptr
      local.get $ptr
      local.get $bread_ptr
      local.get $bytes2read
      call $fd2buf
      local.tee $cur_bytes_read
      i32.eqz
      ;; return on EOF
      if
        local.get $tot_bytes_read
        return
      end

      ;; update the tot bytes read
      local.get $cur_bytes_read
      local.get $tot_bytes_read
      i32.add
      local.set $tot_bytes_read

      br 0
    end

    unreachable
  )

  (func $stdin2buf (param $len i32) (result i32)
    global.get $STDIN
    global.get $FD_READ_IOVEC_PTR
    global.get $FD_READ_IOBUF_PTR
    global.get $FD_READ_BREAD_PTR
    local.get $len
    call $fd2buf_full_or_eof
  )

  (func $buf2stdout
    (param $fd i32)
    (param $iovec_ptr i32)
    (param $iobuf_ptr i32)
    (param $bwrit_ptr i32)

    (param $len i32)

    (result i32) ;; number of bytes wrote

    (local $wrote_bytes i32)

    ;; setup the iovec
    local.get $iovec_ptr
    local.get $iobuf_ptr
    i32.store offset=0
    local.get $iovec_ptr
    local.get $len
    i32.store offset=4

    local.get $fd
    local.get $iovec_ptr
    i32.const 1 ;; single buffer
    local.get $bwrit_ptr
    call $fd_write
    i32.const 0
    i32.ne
    if
      i32.const 1
      call $proc_exit
      i32.const -1
      return
    end

    local.get $bwrit_ptr
    i32.load
    local.tee $wrote_bytes
    local.get $len
    i32.ne
    if
      i32.const 1
      call $proc_exit
      i32.const -1
      return
    end

    local.get $wrote_bytes
  )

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

  (func $print_cstr (param $cstr i32)
    (local $len i32)

    local.get $cstr
    call $cstr2len
    local.set $len

    global.get $STDOUT
    global.get $FD_WRIT_IOVEC_PTR
    local.get $cstr
    global.get $FD_WRIT_BWRIT_PTR
    local.get $len
    call $buf2stdout
    drop

    ;; write the new line
    global.get $FD_WRIT_IOBUF_PTR
    i32.const 0x0000_000a
    i32.store8

    global.get $STDOUT
    global.get $FD_WRIT_IOVEC_PTR
    global.get $FD_WRIT_IOBUF_PTR
    global.get $FD_WRIT_BWRIT_PTR
    i32.const 1
    call $buf2stdout
    drop
  )

  (func $print_err (param $eno i32)
    ;; compute the ptr
    global.get $ERRNO_BASE
    local.get $eno
    i32.const 8
    i32.shl
    i32.add

    call $print_cstr
  )

  (func $fd2int
    (param $fd i32)
    (param $iovec_ptr i32)
    (param $iobuf_ptr i32)
    (param $bread_ptr i32)

    (result i32)

    local.get $fd
    local.get $iovec_ptr
    local.get $iobuf_ptr
    local.get $bread_ptr
    i32.const 4
    call $fd2buf
    i32.const 4
    i32.ne
    if
      i32.const 1
      call $proc_exit
      i32.const -1
      return
    end

    local.get $iobuf_ptr
    i32.load
  )

  (func $stdin2int (result i32)
    global.get $STDIN
    global.get $FD_READ_IOVEC_PTR
    global.get $FD_READ_IOBUF_PTR
    global.get $FD_READ_BREAD_PTR
    call $fd2int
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

  (func $eno2validated (param $eno i32) (result i32)
    local.get $eno
    global.get $ENO_MIN
    global.get $ENO_MAX
    call $i32clamp
    local.get $eno
    i32.ne
    if
      i32.const 2
      call $proc_exit
      unreachable
    end

    local.get $eno
  )

  (func $main (export "_start")
    call $stdin2int
    call $eno2validated
    call $print_err
  )

)
