.intel_syntax noprefix

# Linux x86-64 syscall numbers
.equ SYS_READ, 0
.equ SYS_WRITE, 1
.equ SYS_OPEN, 2
.equ SYS_CLOSE, 3
.equ SYS_GETPID, 39
.equ SYS_FORK, 57
.equ SYS_EXECVE, 59
.equ SYS_EXIT, 60
.equ SYS_WAIT4, 61
.equ SYS_UNLINK, 87

# File open flags
.equ O_RDONLY, 0
.equ O_WRONLY, 1
.equ O_CREAT, 64
.equ O_TRUNC, 512

# Standard file descriptors
.equ STDIN, 0
.equ STDOUT, 1
.equ STDERR, 2

# Token Types
.equ TOK_EOF, 0
.equ TOK_INT, 1
.equ TOK_IDENT, 2
.equ TOK_STR, 3
.equ TOK_FLOAT, 4

# Bhailang Keywords & Literals
.equ TOK_HI_BHAI, 10
.equ TOK_BYE_BHAI, 11
.equ TOK_BHAI_YE_HAI, 12
.equ TOK_BOL_BHAI, 13
.equ TOK_AGAR_BHAI, 14
.equ TOK_NAHI_TO_BHAI, 15
.equ TOK_WARNA_BHAI, 16
.equ TOK_JAB_TAK_BHAI, 17
.equ TOK_BAS_KAR_BHAI, 18
.equ TOK_AGLA_DEKH_BHAI, 19
.equ TOK_SAHI, 20
.equ TOK_GALAT, 21
.equ TOK_NALLA, 22
.equ TOK_KAAM_BHAI, 23
.equ TOK_WAPAS_BHAI, 24
.equ TOK_JAGAH_BHAI, 29

# Type Keywords
.equ TOK_I8, 25
.equ TOK_I16, 26
.equ TOK_I32, 27
.equ TOK_I64, 28

# Operators & Punctuation
.equ TOK_PLUS, 30
.equ TOK_MINUS, 31
.equ TOK_STAR, 32
.equ TOK_SLASH, 33
.equ TOK_PERCENT, 34
.equ TOK_ASSIGN, 35
.equ TOK_PLUS_ASSIGN, 36
.equ TOK_MINUS_ASSIGN, 37
.equ TOK_STAR_ASSIGN, 38
.equ TOK_SLASH_ASSIGN, 39
.equ TOK_PERCENT_ASSIGN, 40
.equ TOK_EQ, 41
.equ TOK_NEQ, 42
.equ TOK_LT, 43
.equ TOK_LTE, 44
.equ TOK_GT, 45
.equ TOK_GTE, 46
.equ TOK_AND, 47
.equ TOK_OR, 48
.equ TOK_NOT, 49
.equ TOK_LPAREN, 50
.equ TOK_RPAREN, 51
.equ TOK_LBRACE, 52
.equ TOK_RBRACE, 53
.equ TOK_COMMA, 54
.equ TOK_SEMICOLON, 55
.equ TOK_LBRACKET, 56
.equ TOK_RBRACKET, 57
.equ TOK_COLON, 58
.equ TOK_BIT_AND, 59
.equ TOK_BIT_OR, 60
.equ TOK_BIT_XOR, 61
.equ TOK_BIT_NOT, 62
.equ TOK_SHL, 63
.equ TOK_SHR, 64
.equ TOK_F64, 65
.equ TOK_F32, 66
.equ TOK_SACH, 67
.equ TOK_SHABD, 68
.equ TOK_KHUD, 69
.equ TOK_DHANCHA_BHAI, 70
.equ TOK_NIYAM_BHAI, 71
.equ TOK_MANGAO_BHAI, 72
.equ TOK_DOT, 73
.equ TOK_BAHAR_KAAM_BHAI, 74

# Runtime Value Tags (16-byte tagged values: [tag: qword, val: qword])
.equ TAG_NALLA, 0
.equ TAG_INT, 1
.equ TAG_I64, 1
.equ TAG_BOOL, 2
.equ TAG_STR, 3
.equ TAG_I8, 4
.equ TAG_I16, 5
.equ TAG_I32, 6
.equ TAG_BUF, 7
.equ TAG_ARENA, 8
.equ TAG_F64, 9
.equ TAG_F32, 10
.equ TAG_REF, 11

# Compile-time type ids
.equ TYPE_DYNAMIC, 0
.equ TYPE_STRUCT_BASE, 0x1000
.equ TYPE_PROTO_BASE, 0x2000

# Struct / protocol compile-time limits
.equ MAX_STRUCTS, 64
.equ MAX_FIELDS, 32
.equ STRUCT_ENTRY_SIZE, 104    # name(64) + name_len(8) + field_count(8) + size(8) + align(8) + module_id(8)
.equ FIELD_ENTRY_SIZE, 96      # name(64) + name_len(8) + offset(8) + type(8) + width(8)
.equ MAX_STRUCT_SIZE, 256
.equ MAX_USER_METHODS, 256

.equ MAX_PROTOCOLS, 32
.equ MAX_PROTO_METHODS, 16
.equ PROTO_ENTRY_SIZE, 184     # name(64) + name_len(8) + method_count(8) + frozen(8) + payload(8) + total(8) + impl_count(8) + impl_ids[8](64) + module_id(8)
.equ PROTO_METHOD_SIZE, 240    # same layout as a user function entry
.equ PROTO_MAX_PAYLOAD, 256
.equ MAX_PROTO_IMPLS, 8

# Module limits. Module ids are 1-based; 0 means the user program.
.equ MAX_MODULES, 15
.equ MAX_IMPORTS, 16
.equ MODULE_ENTRY_SIZE, 32     # name_ptr(8) + name_len(8) + source_ptr(8) + source_len(8)
.equ MODULE_ID_IO, 1
.equ MODULE_ID_PAATH, 2
.equ MODULE_ID_SOOCHI, 3
.equ MODULE_ID_KATARA, 4
.equ MODULE_ID_NAKSHA, 5
.equ MODULE_ID_SAMUH, 6
.equ MODULE_ID_JAAL, 7
.equ MODULE_ID_TCP, 8
.equ MODULE_ID_UDP, 9
.equ MODULE_ID_PRAKRIYA, 10
.equ MODULE_ID_DNS, 11
.equ MODULE_ID_TLS, 12
.equ MODULE_ID_JSON, 13
.equ MODULE_ID_KRYPTO, 14
.equ MODULE_ID_DHAGA, 15

# Buffer & Table Capacities
.equ SRC_BUF_SIZE, 1048576        # 1 MB source buffer
.equ MAX_TOKENS, 65536            # 64K tokens
.equ TOKEN_SIZE, 32               # type(8), val/ptr(8), len(8), line(8)
.equ OUT_BUF_SIZE, 4194304        # 4 MB assembly output buffer
.equ RODATA_BUF_SIZE, 524288      # 512 KB rodata buffer
.equ GLOBALS_BSS_BUF_SIZE, 65536  # 64 KB globals .bss buffer
.equ MAX_SYMBOLS, 1024            # 1024 local variables
.equ SYMBOL_SIZE, 128             # name(64) + name_len(8) + stack_offset(8) + var_type(8) + region_id(8) + is_dead(8) + var_size(8) + global_id(8) + pad(8)
.equ MAX_REGIONS, 64              # max nested jagah bhai blocks
.equ MAX_USER_FNS, 256            # 256 user-defined functions and methods
.equ USER_FN_SIZE, 240            # name(64) + name_len(8) + param_count(8) + ret_type(8) + param_types(16*8) + recv_type(8) + module_id(8) + body_parsed(8)
.equ MAX_PARAMS, 16
.equ MAX_SCOPES, 64
.equ MAX_LOOP_DEPTH, 64
