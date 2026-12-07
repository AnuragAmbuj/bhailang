#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

if [ ! -x ./bhaic ]; then
    echo "Building bhaic..."
    as src/main.s -o bhaic.o
    ld bhaic.o -o bhaic
    rm -f bhaic.o
fi

pass=0
fail=0

run_test() {
    local name="$1"
    local file="$2"
    local expected="$3"
    local bin="/tmp/bhai_test_${name}"

    ./bhaic "$file" -o "$bin"
    local actual
    actual="$("$bin")"
    rm -f "$bin"

    if [ "$actual" = "$expected" ]; then
        echo "[PASS] $name"
        pass=$((pass + 1))
    else
        echo "[FAIL] $name"
        echo "Expected:"
        printf '%s\n' "$expected"
        echo "Actual:"
        printf '%s\n' "$actual"
        fail=$((fail + 1))
    fi
}

run_test "01_hello" "examples/01_hello.bhai" $'Hello, Bhailang!\n42 sahi galat nalla\nLine1\nLine2\tTabbed'

run_test "02_variables_math" "examples/02_variables_math.bhai" $'a + b = 13\na - b = 7\na * b = 30\na / b = 3\na % b = 1\nneg: -10 not_sahi: galat not_nalla: sahi\nuninit: nalla\ncompound a = 6\nResult is: 123 (sahi)'

run_test "03_control_flow" "examples/03_control_flow.bhai" $'exact fifteen\nstrings match\ninner x = 99\nouter x = 15\nshort-circuit || ok\nshort-circuit && ok'

run_test "04_loops" "examples/04_loops.bhai" $'1\n3\n5\n7\nfib: 0\nfib: 1\nfib: 1\nfib: 2\nfib: 3\nfib: 5\nfib: 8\nfib: 13'

run_test "05_sized_ints_bitwise" "examples/05_sized_ints_bitwise.bhai" $'i8 max: 127\ni8 wrap: -128\ni16 wrap: -32768\ni32 wrap: -2147483648\ni64 hex: 4294967296\ncast i8(255): -1 cast i16(65535): -1\nand: 5 or: 95 xor: 90\nshl: 256 shr: 16 not0: -1'

run_test "06_functions" "examples/06_functions.bhai" $'add(10, 20): 30\nfact(6): 720\nNamaste Bhai\nNamaste Bhai\nvoid ret: nalla'

run_test "07_buffers_files" "examples/07_buffers_files.bhai" $'buf str: AZC len: 3 s[1]: 90\nwritten: 24 content: Hello from Bhailang I/O!\nargc >= 1: sahi pid > 0: sahi'

run_test "08_network" "examples/08_network.bhai" $'received: Ping from Bhailang client!'

run_test "10_arena_memory" "examples/10_arena_memory.bhai" $'initial used: 0\nhello arena! used > 0: sahi\nchained used >= 5000: sahi\nafter reset: 0\nreused used > 0: sahi\narena freed ok'

run_test "11_hinglish_syntax" "examples/11_hinglish_syntax.bhai" $'ank: -128 -32768 -2147483648 4294967296 -1\ndabba: BHAI lambai: 4 used > 0: sahi\npanna: BHAI\nsaaf: 0'

run_test "12_jagah_scoped" "examples/12_jagah_scoped.bhai" $'Namaste, Bhai!\nbuf: OK\niter 1\niter 3'

run_test "13_floats" "examples/13_floats.bhai" $'basic: 1.5 0.25 1000 0.015\nmath: 3.5 6 0.333333\npromote: 2.5 7\ncompare: sahi sahi sahi sahi\ncast: 3 -3 1000\nspecial: inf -inf nan\ntyped: 1.25\ndoubled: 2.5\ntruthy: sahi galat'

run_test "14_structs" "examples/14_structs.bhai" $'literal: 1 2 sum: 3\nfield write: 5 7\nafter shift: 8 6 14\nadd_points: 18 26 44\ncopy vs source: 8 99\nnested: 99 7 20 edge'

run_test "15_protocols" "examples/15_protocols.bhai" $'boxed copy:\ncircle 12.56\nsource struct:\ncircle 314\nrect:\nrect 12\nafter protocol assignment:\nrect 12\nreturned from function:\ncircle 3.14\nindependent copy:\nrect 12\nscaled rect:\n24'

run_test "15b_protocols_multi" "examples/15b_protocols_multi.bhai" $'9 square'

# Negative compile-time memory safety tests
run_compile_err_test() {
    local name="$1"
    local code="$2"
    local expected_substr="$3"
    local tmp="/tmp/bhai_neg_${name}.bhai"
    printf '%s\n' "$code" > "$tmp"
    local err_out
    if err_out="$(./bhaic "$tmp" -o "/tmp/bhai_neg_${name}" 2>&1)"; then
        echo "[FAIL] $name (expected compile error, but succeeded)"
        rm -f "$tmp" "/tmp/bhai_neg_${name}"
        fail=$((fail + 1))
        return
    fi
    rm -f "$tmp"
    if printf '%s' "$err_out" | grep -q "$expected_substr"; then
        echo "[PASS] $name"
        pass=$((pass + 1))
    else
        echo "[FAIL] $name (unexpected error: $err_out)"
        fail=$((fail + 1))
    fi
}

run_compile_err_test "compile_uaf" $'hi bhai\n    bhai ye hai a = jagah_banao(4096);\n    jagah_chhodo(a);\n    bol bhai jagah_kitni(a);\nbye bhai' "freed"

run_compile_err_test "compile_escape" $'hi bhai\n    bhai ye hai outer = "";\n    jagah bhai {\n        bhai ye hai inner = "hi" + "!";\n        outer = inner;\n    }\nbye bhai' "escape"

# Float compile-time and runtime error tests
run_compile_err_test "compile_f32_decl" $'hi bhai\n    bhai ye hai x: f32 = 1.5;\nbye bhai' "reserved for a future release"

run_compile_err_test "compile_f32_cast" $'hi bhai\n    bol bhai f32(1.5);\nbye bhai' "reserved for a future release"

run_compile_err_test "compile_float_overflow" $'hi bhai\n    bol bhai 1e400;\nbye bhai' "float literal out of range"

# Struct compile-time checks
run_compile_err_test "struct_missing_field" $'hi bhai\n    dhancha bhai Point { x: i32; y: i32; }\n    bhai ye hai p = Point(x: 1);\nbye bhai' "missing struct field"

run_compile_err_test "struct_dup_field" $'hi bhai\n    dhancha bhai Point { x: i32; y: i32; }\n    bhai ye hai p = Point(x: 1, x: 2);\nbye bhai' "duplicate struct field"

run_compile_err_test "struct_unknown_field" $'hi bhai\n    dhancha bhai Point { x: i32; y: i32; }\n    bhai ye hai p = Point(z: 1, y: 2);\nbye bhai' "unknown struct field"

run_compile_err_test "struct_uninitialized" $'hi bhai\n    dhancha bhai Point { x: i32; y: i32; }\n    bhai ye hai p: Point;\nbye bhai' "must be initialized"

run_compile_err_test "struct_scalar_mismatch" $'hi bhai\n    dhancha bhai Point { x: i32; y: i32; }\n    bhai ye hai p = Point(x: 1, y: 2);\n    bhai ye hai n: i32 = p;\nbye bhai' "struct types do not match"

run_compile_err_test "struct_khud_outside" $'hi bhai\n    bol bhai khud.x;\nbye bhai' "only valid inside a method"

run_compile_err_test "struct_print_rejected" $'hi bhai\n    dhancha bhai Point { x: i32; y: i32; }\n    bhai ye hai p = Point(x: 1, y: 2);\n    bol bhai p;\nbye bhai' "struct value not allowed here"

run_compile_err_test "struct_param_mismatch" $'hi bhai\n    dhancha bhai Point { x: i32; y: i32; }\n    dhancha bhai Rect { w: i32; h: i32; }\n    kaam bhai f(p: Point) { }\n    bhai ye hai r = Rect(w: 1, h: 2);\n    f(r);\nbye bhai' "struct types do not match"

# Protocol compile-time checks
run_compile_err_test "proto_no_impl" $'hi bhai\n    niyam bhai Shape { kaam bhai area(): f64; }\n    kaam bhai f(s: Shape) { }\nbye bhai' "protocol has no implementors"

run_compile_err_test "proto_late_impl" $'hi bhai\n    niyam bhai Shape { kaam bhai area(): f64; }\n    dhancha bhai Circle niyam bhai Shape { r: f64; }\n    kaam bhai Circle.area(): f64 { wapas bhai khud.r; }\n    kaam bhai f(s: Shape) { }\n    dhancha bhai Rect niyam bhai Shape { w: f64; }\n    kaam bhai Rect.area(): f64 { wapas bhai khud.w; }\nbye bhai' "protocol used before all implementors"

run_compile_err_test "proto_missing_method" $'hi bhai\n    niyam bhai Shape { kaam bhai area(): f64; kaam bhai name(): shabd; }\n    dhancha bhai Circle niyam bhai Shape { r: f64; }\n    kaam bhai Circle.area(): f64 { wapas bhai khud.r; }\n    kaam bhai f(s: Shape) { }\nbye bhai' "does not implement protocol method"

run_compile_err_test "proto_sig_mismatch" $'hi bhai\n    niyam bhai Shape { kaam bhai area(): f64; }\n    dhancha bhai Circle niyam bhai Shape { r: f64; }\n    kaam bhai Circle.area(): i32 { wapas bhai 1; }\n    kaam bhai f(s: Shape) { }\nbye bhai' "method signature mismatch"

run_compile_err_test "proto_field" $'hi bhai\n    niyam bhai Shape { kaam bhai area(): f64; }\n    dhancha bhai Holder { s: Shape; }\nbye bhai' "protocol fields are not supported"

run_compile_err_test "proto_nalla" $'hi bhai\n    niyam bhai Shape { kaam bhai area(): f64; }\n    dhancha bhai Circle niyam bhai Shape { r: f64; }\n    kaam bhai Circle.area(): f64 { wapas bhai khud.r; }\n    bhai ye hai s: Shape = nalla;\nbye bhai' "protocol value cannot be nalla"

run_compile_err_test "proto_print" $'hi bhai\n    niyam bhai Shape { kaam bhai area(): f64; }\n    dhancha bhai Circle niyam bhai Shape { r: f64; }\n    kaam bhai Circle.area(): f64 { wapas bhai khud.r; }\n    bhai ye hai c = Circle(r: 1.0);\n    bhai ye hai s: Shape = c;\n    bol bhai s;\nbye bhai' "struct value not allowed here"

run_compile_err_test "proto_sig_type" $'hi bhai\n    niyam bhai A { kaam bhai f(x: A); }\nbye bhai' "protocol types are not allowed"

run_compile_err_test "proto_untyped_param" $'hi bhai\n    niyam bhai Shape { kaam bhai area(): i32; }\n    dhancha bhai P niyam bhai Shape { a: i32; }\n    kaam bhai P.area(): i32 { wapas bhai khud.a; }\n    kaam bhai f(x) { }\n    bhai ye hai p = P(a: 1);\n    bhai ye hai s: Shape = p;\n    f(s);\nbye bhai' "struct types do not match"

run_runtime_err_test() {
    local name="$1"
    local code="$2"
    local expected_substr="$3"
    local tmp="/tmp/bhai_rterr_${name}.bhai"
    local bin="/tmp/bhai_rterr_${name}"
    printf '%s\n' "$code" > "$tmp"
    if ! ./bhaic "$tmp" -o "$bin" 2>/dev/null; then
        echo "[FAIL] $name (compile failed unexpectedly)"
        rm -f "$tmp" "$bin"
        fail=$((fail + 1))
        return
    fi
    local err_out
    if err_out="$("$bin" 2>&1)"; then
        echo "[FAIL] $name (expected runtime error, but succeeded)"
        rm -f "$tmp" "$bin"
        fail=$((fail + 1))
        return
    fi
    rm -f "$tmp" "$bin"
    if printf '%s' "$err_out" | grep -q "$expected_substr"; then
        echo "[PASS] $name"
        pass=$((pass + 1))
    else
        echo "[FAIL] $name (unexpected error: $err_out)"
        fail=$((fail + 1))
    fi
}

run_runtime_err_test "runtime_f64_from_nalla" $'hi bhai\n    bol bhai f64(nalla);\nbye bhai' "invalid operand types"

run_runtime_err_test "runtime_float_bad_arith" $'hi bhai\n    bol bhai 1.5 - nalla;\nbye bhai' "invalid operand types"

run_runtime_err_test "runtime_float_cast_range" $'hi bhai\n    bol bhai i32(1e300);\nbye bhai' "invalid float conversion"

run_runtime_err_test "runtime_float_cast_nan" $'hi bhai\n    bol bhai i32(0.0 / 0.0);\nbye bhai' "invalid float conversion"

# Also test -S assembly emission flag
./bhaic examples/01_hello.bhai -S -o /tmp/bhai_test_asm.s
if [ -s /tmp/bhai_test_asm.s ]; then
    echo "[PASS] emit_asm_flag"
    pass=$((pass + 1))
else
    echo "[FAIL] emit_asm_flag"
    fail=$((fail + 1))
fi
rm -f /tmp/bhai_test_asm.s

echo "Summary: $pass passed, $fail failed"
[ "$fail" -eq 0 ]
