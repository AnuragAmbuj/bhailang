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
