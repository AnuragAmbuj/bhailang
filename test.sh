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

run_test "16_modules" "examples/16_modules.bhai" $'write: sahi 17 0\nread: sahi Namaste Bhailang! 0\nmissing: galat -1\nchhapo: ok\nstdout: sahi 11\nlen: 17\neq: sahi galat\nslice: sahi Bhailang 0\nbad_slice: galat 1\nmanual: sahi manual'

run_test "17_geometry_pipeline" "examples/17_geometry_pipeline.bhai" $'ring_shape 78.5 31.4\nbox_shape 12 14\ncombined: 90.5\nmoved_proto: 15 17\norig_struct: 10 20\nmoved_struct: 11 21\nio: sahi sahi ring_shape:box_shape ring_shape'

run_test "18_ledger_parser" "examples/18_ledger_parser.bhai" $'row_ok:active 2.5\nrow_ok:active 5\nrow_ok:inactive 0\nrow_ok:active 10\nbatch/top_ok:active 15\ngrand_total: 17.5\nledger_io: sahi sahi lines: 4 bytes: 58'

run_test "19_data_structures" "examples/19_data_structures.bhai" $'il_empty: sahi 0\nil_empty_pop: galat 1\nil_len_cap: 10 16\nil_pao_3: sahi 30\nil_after_rakho: 999\nil_hatao_3: sahi 999 9 40\nil_oob: galat 1\nil_nikalo: sahi 90 8\nil_saaf: sahi 0\nsl: 3 do ek teen 1\ndq_len: 11 front: 5 back: 100\ndq_pops: 5 100 9\nsdq: a c b galat\ndher: 200 200 100 galat\nsdher: y x 1\nkatar: 1 1 2 3 galat\nskatar: first second sahi\nsin_get: 22 sahi galat\nsin_del: sahi galat galat 2\nsin_rehash: 28 64 222 72\nsin_saaf: 0 galat\nsn: Bhailang sahi galat\niin: 29 64 144 galat 841\niset_add: sahi sahi galat\niset_state: 27 64 sahi sahi galat\niset_saaf: sahi 0\nsset_add: sahi sahi galat\nsset_ops: sahi sahi galat 1'

run_test "20_networking" "examples/20_networking.bhai" $'tcp accept: 127.0.0.1 sahi\ntcp opts: sahi sahi\ntcp poll: sahi 0 sahi 1\ntcp recv1: sahi HelloTCP! 9 galat\ntcp recv2: sahi sahi PongTCP 7\ntcp eof: sahi sahi sahi 0\nudp timeout: sahi sahi galat sahi\nudp nonblock: sahi sahi\nudp recv1: sahi sahi 1 sahi PingUDP 7 127.0.0.1 sahi\nudp recv2: sahi sahi PongUDP 7 127.0.0.1 19882'

# Data structures & networking edge cases
printf '%s\n' $'hi bhai\n    mangao bhai "soochi";\n    mangao bhai "katara";\n    mangao bhai "naksha";\n    mangao bhai "samuh";\n    mangao bhai "tcp";\n    bhai ye hai l = soochi.int_soochi();\n    bhai ye hai p_empty = l.nikalo();\n    bhai ye hai p_neg = l.pao(-1);\n    bhai ye hai r_oob = l.rakho(0, 42);\n    bhai ye hai h_oob = l.hatao(0);\n    bhai ye hai dq = katara.int_deque();\n    bhai ye hai dq_e = dq.pop_front();\n    bhai ye hai m = naksha.shabd_int_naksha();\n    m.rakho("a", 1);\n    m.rakho("b", 2);\n    m.hatao("a");\n    m.hatao("b");\n    m.rakho("a", 10);\n    bhai ye hai s = samuh.int_samuh();\n    s.daalo(7);\n    s.hatao(7);\n    bhai ye hai c = tcp.connect("127.0.0.1", 1);\n    bol bhai p_empty.ok, p_neg.ok, r_oob.ok, h_oob.ok, dq_e.ok, m.pao("a").val, m.hai("b"), s.hai(7), c.ok, c.err > 0;\nbye bhai' > /tmp/bhai_stdlib_edge.bhai
run_test "stdlib_edge_cases" "/tmp/bhai_stdlib_edge.bhai" $'galat galat galat galat galat 10 galat galat galat sahi'
rm -f /tmp/bhai_stdlib_edge.bhai

# Duplicate module imports are idempotent
printf '%s\n' $'hi bhai\n    mangao bhai "paath";\n    mangao bhai "paath";\n    bol bhai paath.lambai("abcd");\nbye bhai' > /tmp/bhai_mod_dup.bhai
run_test "mod_dup_import" "/tmp/bhai_mod_dup.bhai" $'4'
rm -f /tmp/bhai_mod_dup.bhai

# Unified PR6 integration test: structs + protocols + jagah promotion + io + paath
printf '%s\n' $'hi bhai\n    mangao bhai "io";\n    mangao bhai "paath";\n    niyam bhai Summary {\n        kaam bhai render(): shabd;\n    }\n    dhancha bhai Note niyam bhai Summary {\n        title: shabd;\n        count: i32;\n    }\n    kaam bhai Note.render(): shabd {\n        wapas bhai paath.jodo(khud.title, ":ok");\n    }\n    kaam bhai make_note(): Note {\n        jagah bhai {\n            bhai ye hai s = paath.jodo("doc", "_1");\n            wapas bhai Note(title: s, count: 3);\n        }\n    }\n    bhai ye hai n = make_note();\n    bhai ye hai sum: Summary = n;\n    bhai ye hai p = "/tmp/bhai_pr6_unified.txt";\n    bhai ye hai wr = io.likho(p, sum.render());\n    bhai ye hai rd = io.padho(p);\n    syscall(87, p);\n    bol bhai wr.ok, rd.ok, rd.data, paath.lambai(rd.data);\nbye bhai' > /tmp/bhai_pr6_unified.bhai
run_test "unified_pr6" "/tmp/bhai_pr6_unified.bhai" $'sahi sahi doc_1:ok 8'
rm -f /tmp/bhai_pr6_unified.bhai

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

run_compile_err_test "mod_unknown" $'hi bhai\n    mangao bhai "nahi";\nbye bhai' 'unknown module "nahi"'

run_compile_err_test "mod_not_imported" $'hi bhai\n    io.padho("x");\nbye bhai' 'module "io" is not imported'

run_compile_err_test "mod_no_member" $'hi bhai\n    mangao bhai "io";\n    io.nahi();\nbye bhai' 'module "io" has no member "nahi"'

run_compile_err_test "mod_import_order" $'hi bhai\n    bhai ye hai x = 1;\n    mangao bhai "io";\nbye bhai' "imports must appear immediately after 'hi bhai'"

run_compile_err_test "mod_alias_var" $'hi bhai\n    mangao bhai "io";\n    bhai ye hai io = 1;\nbye bhai' "module name conflicts with declaration"

run_compile_err_test "mod_alias_fn" $'hi bhai\n    mangao bhai "io";\n    kaam bhai io() { }\nbye bhai' "module name conflicts with declaration"

run_compile_err_test "mod_alias_struct" $'hi bhai\n    mangao bhai "io";\n    dhancha bhai io { x: i32; }\nbye bhai' "module name conflicts with declaration"

run_compile_err_test "mod_alias_proto" $'hi bhai\n    mangao bhai "io";\n    niyam bhai io { kaam bhai f(); }\nbye bhai' "module name conflicts with declaration"

run_compile_err_test "mod_type_not_imported" $'hi bhai\n    bhai ye hai r: io.PadhoNatija = nalla;\nbye bhai' 'module "io" is not imported'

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

# Also test -S assembly emission flag and selective module emission
./bhaic examples/01_hello.bhai -S -o /tmp/bhai_test_asm.s
if [ -s /tmp/bhai_test_asm.s ]; then
    echo "[PASS] emit_asm_flag"
    pass=$((pass + 1))
else
    echo "[FAIL] emit_asm_flag"
    fail=$((fail + 1))
fi
rm -f /tmp/bhai_test_asm.s

printf '%s\n' $'hi bhai\n    mangao bhai "paath";\n    bol bhai paath.lambai("abc");\nbye bhai' > /tmp/bhai_paath_only.bhai
./bhaic /tmp/bhai_paath_only.bhai -S -o /tmp/bhai_paath_only.s
if grep -q "__bhai_mod_paath_" /tmp/bhai_paath_only.s && ! grep -q "__bhai_mod_io_" /tmp/bhai_paath_only.s; then
    echo "[PASS] mod_selective_emit"
    pass=$((pass + 1))
else
    echo "[FAIL] mod_selective_emit"
    fail=$((fail + 1))
fi
rm -f /tmp/bhai_paath_only.bhai /tmp/bhai_paath_only.s

printf '%s\n' $'hi bhai\n    mangao bhai "soochi";\n    bhai ye hai s = soochi.int_soochi();\n    s.daalo(1);\n    bol bhai s.lambai();\nbye bhai' > /tmp/bhai_soochi_only.bhai
./bhaic /tmp/bhai_soochi_only.bhai -S -o /tmp/bhai_soochi_only.s
if grep -q "__bhai_mod_soochi_" /tmp/bhai_soochi_only.s && ! grep -q "__bhai_mod_io_" /tmp/bhai_soochi_only.s && ! grep -q "__bhai_mod_tcp_" /tmp/bhai_soochi_only.s; then
    echo "[PASS] mod_selective_emit_soochi"
    pass=$((pass + 1))
else
    echo "[FAIL] mod_selective_emit_soochi"
    fail=$((fail + 1))
fi
rm -f /tmp/bhai_soochi_only.bhai /tmp/bhai_soochi_only.s

# PR9: mutual recursion, duplicate function rejection, parallel bhaic, naksha/samuh cursors, paath ShabdJod & string utilities
printf '%s\n' $'hi bhai\n    kaam bhai is_even(n: i64): sach {\n        agar bhai (n == 0) { wapas bhai sahi; }\n        wapas bhai is_odd(n - 1);\n    }\n    kaam bhai is_odd(n: i64): sach {\n        agar bhai (n == 0) { wapas bhai galat; }\n        wapas bhai is_even(n - 1);\n    }\n    bol bhai is_even(10), is_odd(10), is_even(7), is_odd(7);\nbye bhai' > /tmp/bhai_mutual_rec.bhai
run_test "mutual_recursion" "/tmp/bhai_mutual_rec.bhai" $'sahi galat galat sahi'
rm -f /tmp/bhai_mutual_rec.bhai

run_compile_err_test "dup_fn_rejected" $'hi bhai\n    kaam bhai foo(): i64 { wapas bhai 1; }\n    kaam bhai foo(): i64 { wapas bhai 2; }\nbye bhai' "function already defined"

# Parallel bhaic execution in the same directory
par_ok=1
./bhaic examples/01_hello.bhai -o /tmp/bhai_par_1 &
p1=$!
./bhaic examples/02_variables_math.bhai -o /tmp/bhai_par_2 &
p2=$!
./bhaic examples/04_loops.bhai -o /tmp/bhai_par_3 &
p3=$!
./bhaic examples/06_functions.bhai -o /tmp/bhai_par_4 &
p4=$!
wait $p1 || par_ok=0
wait $p2 || par_ok=0
wait $p3 || par_ok=0
wait $p4 || par_ok=0
if [ "$par_ok" -eq 1 ] && [ -x /tmp/bhai_par_1 ] && [ -x /tmp/bhai_par_2 ] && [ -x /tmp/bhai_par_3 ] && [ -x /tmp/bhai_par_4 ]; then
    /tmp/bhai_par_1 >/dev/null && /tmp/bhai_par_2 >/dev/null && /tmp/bhai_par_3 >/dev/null && /tmp/bhai_par_4 >/dev/null || par_ok=0
fi
rm -f /tmp/bhai_par_1 /tmp/bhai_par_2 /tmp/bhai_par_3 /tmp/bhai_par_4
if [ "$par_ok" -eq 1 ]; then
    echo "[PASS] parallel_bhaic"
    pass=$((pass + 1))
else
    echo "[FAIL] parallel_bhaic"
    fail=$((fail + 1))
fi

# naksha and samuh cursor iteration (empty, tombstones, rehash)
printf '%s\n' $'hi bhai\n    mangao bhai "naksha";\n    mangao bhai "samuh";\n    bhai ye hai sin = naksha.shabd_int_naksha();\n    bol bhai sin.shuru(), sin.kunji_at(0), sin.maan_at(-1);\n    sin.rakho("a", 1);\n    sin.rakho("b", 2);\n    sin.rakho("c", 3);\n    sin.hatao("b");\n    bhai ye hai sum1 = 0;\n    bhai ye hai cnt1 = 0;\n    bhai ye hai it = sin.shuru();\n    jab tak bhai (it >= 0) {\n        sum1 = sum1 + sin.maan_at(it);\n        cnt1 = cnt1 + 1;\n        it = sin.agla(it);\n    }\n    bol bhai cnt1, sum1;\n\n    bhai ye hai iin = naksha.int_int_naksha();\n    bhai ye hai k = 1;\n    jab tak bhai (k <= 20) {\n        iin.rakho(k, k * 10);\n        k = k + 1;\n    }\n    iin.hatao(5);\n    iin.hatao(15);\n    bhai ye hai sum2 = 0;\n    bhai ye hai cnt2 = 0;\n    it = iin.shuru();\n    jab tak bhai (it >= 0) {\n        sum2 = sum2 + iin.maan_at(it);\n        cnt2 = cnt2 + 1;\n        it = iin.agla(it);\n    }\n    bol bhai cnt2, sum2;\n\n    bhai ye hai sn = naksha.shabd_naksha();\n    sn.rakho("x", "X");\n    it = sn.shuru();\n    bol bhai sn.kunji_at(it), sn.maan_at(it), sn.agla(it);\n\n    bhai ye hai iset = samuh.int_samuh();\n    bol bhai iset.shuru(), iset.tattva_at(0);\n    k = 1;\n    jab tak bhai (k <= 18) {\n        iset.daalo(k);\n        k = k + 1;\n    }\n    iset.hatao(3);\n    bhai ye hai isum = 0;\n    bhai ye hai icnt = 0;\n    it = iset.shuru();\n    jab tak bhai (it >= 0) {\n        isum = isum + iset.tattva_at(it);\n        icnt = icnt + 1;\n        it = iset.agla(it);\n    }\n    bol bhai icnt, isum;\n\n    bhai ye hai sset = samuh.shabd_samuh();\n    sset.daalo("ek");\n    sset.daalo("do");\n    sset.hatao("ek");\n    it = sset.shuru();\n    bol bhai sset.tattva_at(it), sset.agla(it);\nbye bhai' > /tmp/bhai_cursor_iter.bhai
run_test "naksha_samuh_cursor" "/tmp/bhai_cursor_iter.bhai" $'-1  0\n2 4\n18 1900\nx X -1\n-1 0\n17 168\ndo -1'
rm -f /tmp/bhai_cursor_iter.bhai

# paath ShabdJod & string utilities
printf '%s\n' $'hi bhai\n    mangao bhai "paath";\n    bhai ye hai j = paath.shabd_jod();\n    j.daalo("ab");\n    j.daalo_byte(99);\n    j.daalo(":");\n    j.daalo_ank(42);\n    j.daalo(",");\n    j.daalo_ank(-9223372036854775808);\n    bhai ye hai built = j.banao();\n    bol bhai j.lambai(), built;\n    j.saaf();\n    bol bhai j.lambai();\n\n    bol bhai paath.khojo("hello world", "world"), paath.khojo("hello", "xyz");\n    bol bhai paath.shamil("bhailang", "lang"), paath.shamil("bhailang", "xyz");\n    bol bhai paath.shuru_hota("bhailang", "bhai"), paath.khatam_hota("bhailang", "lang");\n    bol bhai paath.chhota("AbC!1"), paath.bada("AbC!1");\n    bol bhai paath.kaato_kinare("  \\t hi \\n ");\n    bol bhai paath.badlo("foo bar foo", "foo", "baz");\n\n    bhai ye hai a1 = paath.ank_banao("  -42 ");\n    bhai ye hai a2 = paath.ank_banao("-9223372036854775808");\n    bhai ye hai a3 = paath.ank_banao("9223372036854775808");\n    bhai ye hai a4 = paath.ank_banao("12x");\n    bol bhai a1.ok, a1.val, a2.ok, a2.val, a3.ok, a3.err, a4.ok, a4.err;\nbye bhai' > /tmp/bhai_paath_utils.bhai
run_test "paath_builder_utils" "/tmp/bhai_paath_utils.bhai" $'27 abc:42,-9223372036854775808\n0\n6 -1\nsahi galat\nsahi sahi\nabc!1 ABC!1\nhi\nbaz bar baz\nsahi -42 sahi -9223372036854775808 galat 2 galat 1'
rm -f /tmp/bhai_paath_utils.bhai

# PR10: .bss globals, jaal epoll/poll_many, prakriya process & pipe concurrency
run_test "21_concurrency_globals" "examples/21_concurrency_globals.bhai" $'globals: 17 107 5 999 17\nepoll: sahi sahi sahi sahi\npipe: sahi Namaste from child 18\nwait: sahi sahi 42'

printf '%s\n' $'hi bhai\n    niyam bhai Val { kaam bhai get(): i64; }\n    dhancha bhai Box niyam bhai Val { x: i64; }\n    kaam bhai Box.get(): i64 { wapas bhai khud.x; }\n    bhai ye hai g_x: i64 = 5;\n    bhai ye hai g_box = Box(x: 20);\n    bhai ye hai g_val: Val = Box(x: 30);\n    kaam bhai mutate(d: i64): i64 {\n        g_x = g_x + d;\n        g_box.x = g_box.x + d;\n        wapas bhai g_val.get();\n    }\n    kaam bhai shadow(g_x: i64): i64 {\n        bhai ye hai g_box = Box(x: 1);\n        wapas bhai g_x + g_box.x;\n    }\n    bhai ye hai pv = mutate(4);\n    bol bhai g_x, g_box.x, pv, shadow(100), g_x;\nbye bhai' > /tmp/bhai_globals_fn.bhai
run_test "globals_functions_shadowing" "/tmp/bhai_globals_fn.bhai" $'9 24 30 101 9'
rm -f /tmp/bhai_globals_fn.bhai

run_compile_err_test "global_jagah_escape" $'hi bhai\n    bhai ye hai g_s = "";\n    kaam bhai f() {\n        jagah bhai {\n            bhai ye hai local_s = "abc" + "def";\n            g_s = local_s;\n        }\n    }\n    f();\nbye bhai' "escape"

printf '%s\n' $'hi bhai\n    mangao bhai "jaal";\n    mangao bhai "prakriya";\n    bhai ye hai p = prakriya.pipe_banao();\n    bhai ye hai ep = jaal.epoll_create();\n    bhai ye hai a1 = jaal.epoll_add(ep.val, p.read_fd, 1);\n    bhai ye hai m1 = jaal.epoll_mod(ep.val, p.read_fd, 1);\n    prakriya.pipe_likho(p.write_fd, "ping");\n\n    bhai ye hai evs = jaal.epoll_events_alloc(4);\n    bhai ye hai ew = jaal.epoll_wait(ep.val, evs, 4, 500);\n    bol bhai a1.ok, m1.ok, ew.ok, ew.count, jaal.epoll_event_fd(evs, 0) == p.read_fd, (jaal.epoll_event_events(evs, 0) & 1) != 0;\n\n    bhai ye hai d1 = jaal.epoll_del(ep.val, p.read_fd);\n    bhai ye hai pfds = jaal.pollfd_alloc(1);\n    jaal.pollfd_set(pfds, 0, p.read_fd, 1);\n    bhai ye hai pm = jaal.poll_many(pfds, 1, 500);\n    bol bhai d1.ok, pm.ok, pm.val, (jaal.pollfd_revents(pfds, 0) & 1) != 0;\n\n    prakriya.band_fd(p.read_fd);\n    prakriya.band_fd(p.write_fd);\n    prakriya.band_fd(ep.val);\nbye bhai' > /tmp/bhai_jaal_epoll.bhai
run_test "jaal_epoll_poll_many" "/tmp/bhai_jaal_epoll.bhai" $'sahi sahi sahi 1 sahi sahi\nsahi sahi 1 sahi'
rm -f /tmp/bhai_jaal_epoll.bhai

printf '%s\n' $'hi bhai\n    mangao bhai "prakriya";\n    bhai ye hai p = prakriya.pipe_banao();\n    bhai ye hai fk = prakriya.fork_karo();\n    agar bhai (fk.val == 0) {\n        prakriya.band_fd(p.read_fd);\n        prakriya.dup2_fd(p.write_fd, 1);\n        prakriya.band_fd(p.write_fd);\n        prakriya.exec_cmd("/bin/echo", "hello_exec", "");\n    }\n    prakriya.band_fd(p.write_fd);\n    bhai ye hai rd = prakriya.pipe_padho(p.read_fd, 64);\n    bhai ye hai wt = prakriya.wait_pid(fk.val, galat);\n    prakriya.band_fd(p.read_fd);\n    bol bhai rd.ok, rd.n, wt.ok, wt.exited, wt.code;\n\n    bhai ye hai fk2 = prakriya.fork_karo();\n    agar bhai (fk2.val == 0) {\n        prakriya.exec_cmd("/bin/true", "", "");\n    }\n    bhai ye hai wt2 = prakriya.wait_pid(fk2.val, galat);\n    bol bhai wt2.ok, wt2.exited, wt2.code;\nbye bhai' > /tmp/bhai_prakriya_exec.bhai
run_test "prakriya_process_pipe_exec" "/tmp/bhai_prakriya_exec.bhai" $'sahi 11 sahi sahi 0\nsahi sahi 0'
rm -f /tmp/bhai_prakriya_exec.bhai

# PR11: dns & tls modules
run_test "22_dns_tls" "examples/22_dns_tls.bhai" $'is_ipv4 127.0.0.1: sahi\nis_ipv4 256.1.1.1: galat\nis_ipv4 example.com: galat\nresolve ip: sahi 127.0.0.1\nresolve localhost: sahi 127.0.0.1\nnameserver valid: sahi\nmock dns: sahi 93.184.216.34 0\ntls bad host: galat 22'

printf '%s\n' $'hi bhai\n    mangao bhai "dns";\n    mangao bhai "tls";\n    bol bhai dns.is_ipv4(""), dns.is_ipv4("01.1.1.1"), dns.is_ipv4("1.2.3"), dns.is_ipv4("0.0.0.0"), dns.is_ipv4("255.255.255.255"), dns.is_ipv4("1.2.3.4.");\n    bhai ye hai h1 = dns.resolve_hosts("");\n    bhai ye hai h2 = dns.resolve_hosts("nonexistent.invalid.bhai.test");\n    bol bhai h1.ok, h1.err, h2.ok, h2.err;\n    bhai ye hai s1 = dns.resolve_with_server("", "127.0.0.1", 53);\n    bhai ye hai s2 = dns.resolve_with_server("example.com", "not_an_ip", 53);\n    bhai ye hai s3 = dns.resolve_with_server("example.com", "127.0.0.1", 70000);\n    bol bhai s1.ok, s1.err, s2.ok, s2.err, s3.ok, s3.err;\n    bhai ye hai t1 = tls.connect("example.com", 0);\n    bol bhai t1.ok, t1.err;\nbye bhai' > /tmp/bhai_dns_tls_edges.bhai
run_test "dns_tls_edge_cases" "/tmp/bhai_dns_tls_edges.bhai" $'galat galat galat sahi sahi galat\ngalat 22 galat 2\ngalat 22 galat 22 galat 22\ngalat 22'
rm -f /tmp/bhai_dns_tls_edges.bhai

printf '%s\n' $'hi bhai\n    mangao bhai "dns";\n    bol bhai dns.is_ipv4("127.0.0.1");\nbye bhai' > /tmp/bhai_dns_only.bhai
./bhaic /tmp/bhai_dns_only.bhai -S -o /tmp/bhai_dns_only.s
if grep -q "__bhai_mod_dns_" /tmp/bhai_dns_only.s && ! grep -q "__bhai_mod_tls_" /tmp/bhai_dns_only.s; then
    echo "[PASS] mod_selective_emit_dns"
    pass=$((pass + 1))
else
    echo "[FAIL] mod_selective_emit_dns"
    fail=$((fail + 1))
fi
rm -f /tmp/bhai_dns_only.bhai /tmp/bhai_dns_only.s

# PR12: json & krypto modules
run_test "23_json_krypto" "examples/23_json_krypto.bhai" $'json validate valid: sahi\njson validate invalid: galat\njson validate array: sahi\njson get_str: sahi Bhailang\njson get_int: sahi 12\njson get_bool: sahi sahi\njson get_missing: galat\njson built: {"lang":"bhai\\"lang","pr":12,"fast":true}\njson built valid: sahi\nhex encode abc: 616263\nhex decode ok: sahi abc\nhex decode bad: galat\nb64 foobar: Zm9vYmFy -> sahi foobar\nb64 foo: Zm9v\nb64 f: Zg== -> sahi f\ncrc32 123456789: 3421780262\nsha256 empty: e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855\nsha256 abc: ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad\nsha256 multi: 248d6a61d20638b8e5c026930c3e6039a33ce45964ff2167f6ecedd419db06c1'

printf '%s\n' $'hi bhai\n    mangao bhai "json";\n    bol bhai json.validate("123").ok;\nbye bhai' > /tmp/bhai_json_only.bhai
./bhaic /tmp/bhai_json_only.bhai -S -o /tmp/bhai_json_only.s
if grep -q "__bhai_mod_json_" /tmp/bhai_json_only.s && ! grep -q "__bhai_mod_krypto_" /tmp/bhai_json_only.s; then
    echo "[PASS] mod_selective_emit_json"
    pass=$((pass + 1))
else
    echo "[FAIL] mod_selective_emit_json"
    fail=$((fail + 1))
fi
rm -f /tmp/bhai_json_only.bhai /tmp/bhai_json_only.s

# PR12: C static FFI (bahar kaam bhai), CLI linker pass-through, and gated runtime shims
cat << 'EOF' > /tmp/bhai_ffi_lib.s
.intel_syntax noprefix
.section .bss
.align 8
ffi_out_buf: .skip 64
ffi_side: .quad 0
.section .rodata
ffi_str_hi: .asciz "Hi, "
ffi_str_null: .asciz "null"
ffi_str_xyz: .asciz "XYZ"
ffi_str_xyx: .asciz "XYX"
.section .text
.global ffi_add6
ffi_add6:
    mov rax, rdi
    add rax, rsi
    add rax, rdx
    add rax, rcx
    add rax, r8
    add rax, r9
    ret
.global ffi_ret_i8
ffi_ret_i8:
    mov eax, edi
    neg al
    ret
.global ffi_ret_i16
ffi_ret_i16:
    mov eax, edi
    shl ax, 1
    ret
.global ffi_ret_i32
ffi_ret_i32:
    mov eax, edi
    sub eax, 10
    ret
.global ffi_is_even
ffi_is_even:
    mov rax, rdi
    and rax, 1
    xor rax, 1
    ret
.global ffi_mix_f64
ffi_mix_f64:
    sub rsp, 24
    mov qword ptr [rsp], rdi
    movsd qword ptr [rsp + 8], xmm0
    movsd qword ptr [rsp + 16], xmm1
    mov rdi, rsi
    call strlen
    cvtsi2sd xmm2, rax
    cvtsi2sd xmm3, qword ptr [rsp]
    movsd xmm0, qword ptr [rsp + 8]
    addsd xmm0, xmm0
    addsd xmm0, xmm3
    addsd xmm0, xmm2
    addsd xmm0, qword ptr [rsp + 16]
    add rsp, 24
    ret
.global ffi_greet
ffi_greet:
    push rbx
    push r12
    mov rbx, rdi
    lea rsi, [ffi_str_null + rip]
    call strcmp
    test eax, eax
    jz .Lfg_null
    mov rdi, rbx
    call strlen
    mov r12, rax
    lea rdi, [ffi_out_buf + rip]
    lea rsi, [ffi_str_hi + rip]
    mov rdx, 4
    call memcpy
    lea rdi, [ffi_out_buf + 4 + rip]
    mov rsi, rbx
    mov rdx, r12
    call memcpy
    lea rcx, [ffi_out_buf + rip]
    mov byte ptr [rcx + 4 + r12], '!'
    mov byte ptr [rcx + 5 + r12], 0
    mov rax, rcx
    pop r12
    pop rbx
    ret
.Lfg_null:
    xor rax, rax
    pop r12
    pop rbx
    ret
.global ffi_fill_and_move
ffi_fill_and_move:
    push rbx
    push r12
    mov rbx, rdi
    mov r12, rsi
    mov rdi, rbx
    mov rsi, 'A'
    mov rdx, r12
    call memset
    mov rdi, rbx
    lea rsi, [ffi_str_xyz + rip]
    mov rdx, 3
    call memcpy
    lea rdi, [rbx + 2]
    mov rsi, rbx
    mov rdx, 3
    call memmove
    mov rdi, rbx
    lea rsi, [ffi_str_xyx + rip]
    mov rdx, 3
    call strncmp
    movsxd rax, eax
    pop r12
    pop rbx
    ret
.global ffi_set_side
ffi_set_side:
    mov qword ptr [ffi_side + rip], rdi
    ret
.global ffi_get_side
ffi_get_side:
    mov rax, qword ptr [ffi_side + rip]
    ret
EOF
as /tmp/bhai_ffi_lib.s -o /tmp/bhai_ffi_lib.o
ar rcs /tmp/libbhaiffi.a /tmp/bhai_ffi_lib.o
cat << 'EOF' > /tmp/bhai_ffi_test.bhai
hi bhai
    mangao bhai "json";
    mangao bhai "krypto";
    bahar kaam bhai ffi_add6(a: i64, b: i64, c: i64, d: i64, e: i64, f: i64): i64;
    bahar kaam bhai ffi_ret_i8(x: i8): i8;
    bahar kaam bhai ffi_ret_i16(x: i16): i16;
    bahar kaam bhai ffi_ret_i32(x: i32): i32;
    bahar kaam bhai ffi_is_even(x: i64): sach;
    bahar kaam bhai ffi_mix_f64(a: i64, x: f64, s: shabd, y: f64): f64;
    bahar kaam bhai ffi_greet(name: shabd): shabd;
    bahar kaam bhai ffi_fill_and_move(b, n: i64): i64;
    bahar kaam bhai ffi_set_side(v: i64);
    bahar kaam bhai ffi_get_side(): i64;

    bol bhai ffi_add6(1, 2, 3, 4, 5, 6);
    bol bhai ffi_ret_i8(42), ffi_ret_i16(-100), ffi_ret_i32(5);
    bol bhai ffi_is_even(4), ffi_is_even(5);
    bol bhai ffi_mix_f64(10, 1.5, "abcd", 0.5);
    bol bhai ffi_greet("Bhai"), ffi_greet("null");
    bhai ye hai b = buf_new(8);
    bol bhai ffi_fill_and_move(b, 6);
    bhai ye hai vret = ffi_set_side(99);
    bol bhai vret, ffi_get_side();
bye bhai
EOF
./bhaic /tmp/bhai_ffi_test.bhai -o /tmp/bhai_ffi_bin -L /tmp -l bhaiffi
ffi_actual="$(/tmp/bhai_ffi_bin)"
ffi_expected=$'21\n-42 -200 -5\nsahi galat\n17.5\nHi, Bhai! nalla\n0\nnalla 99'
ldd_out="$(ldd /tmp/bhai_ffi_bin 2>&1 || true)"
if [ "$ffi_actual" = "$ffi_expected" ] && printf '%s' "$ldd_out" | grep -q "not a dynamic executable"; then
    echo "[PASS] ffi_static_c_interop"
    pass=$((pass + 1))
else
    echo "[FAIL] ffi_static_c_interop"
    fail=$((fail + 1))
fi
rm -f /tmp/bhai_ffi_lib.s /tmp/bhai_ffi_lib.o /tmp/libbhaiffi.a /tmp/bhai_ffi_test.bhai /tmp/bhai_ffi_bin

printf '%s\n' $'hi bhai\n    bol bhai 1;\nbye bhai' > /tmp/bhai_no_ffi.bhai
./bhaic /tmp/bhai_no_ffi.bhai -S -o /tmp/bhai_no_ffi.s
if ! grep -qE "memcpy|memset|memmove|strlen|strcmp|strncmp|__bhai_cstr_to_shabd" /tmp/bhai_no_ffi.s; then
    echo "[PASS] ffi_zero_extra_symbols"
    pass=$((pass + 1))
else
    echo "[FAIL] ffi_zero_extra_symbols"
    fail=$((fail + 1))
fi
rm -f /tmp/bhai_no_ffi.bhai /tmp/bhai_no_ffi.s

# PR13: dhaga (1:1 OS threads, futex mutex, atomics, bounded MPMC channels)
run_test "24_threads" "examples/24_threads.bhai" $'atomic: 2000\nmutex: 2000\njoins: 1001 1002 1003 1004\ntid_ok: sahi\ncas: sahi galat 2026\ntry_lock: sahi galat\nint_sandesh: 210 galat\nshabd_sandesh: alpha beta gamma galat'

printf '%s\n' $'hi bhai\n    mangao bhai "dhaga";\n    bhai ye hai a = dhaga.atomic_banao(7);\n    bol bhai a.load();\n    a.band();\nbye bhai' > /tmp/bhai_dhaga_only.bhai
./bhaic /tmp/bhai_dhaga_only.bhai -S -o /tmp/bhai_dhaga_only.s
if grep -q "__bhai_mod_dhaga_" /tmp/bhai_dhaga_only.s && ! grep -q "__bhai_mod_json_" /tmp/bhai_dhaga_only.s; then
    echo "[PASS] mod_selective_emit_dhaga"
    pass=$((pass + 1))
else
    echo "[FAIL] mod_selective_emit_dhaga"
    fail=$((fail + 1))
fi
rm -f /tmp/bhai_dhaga_only.bhai /tmp/bhai_dhaga_only.s

echo "Summary: $pass passed, $fail failed"
[ "$fail" -eq 0 ]
