# Protocols (`niyam bhai`)

Protocols define named method contracts that structs can explicitly implement.
A protocol can be used as the type of a variable, parameter, or return value.

## Declaration and implementation

Protocol method signatures may use scalar types (`i8`–`i64`, `f64`, `sach`,
`shabd`) or concrete structs, not protocol types:

```bhai
niyam bhai Shape {
    kaam bhai area(): f64;
    kaam bhai label(): shabd;
}

dhancha bhai Circle niyam bhai Shape {
    r: f64;
}

kaam bhai Circle.area(): f64 {
    wapas bhai 3.14 * khud.r * khud.r;
}

kaam bhai Circle.label(): shabd {
    wapas bhai "circle";
}
```

Implementation is explicit (`dhancha bhai Type niyam bhai Proto`) and nominal:
every method in the protocol must be implemented on the struct with an exact
matching signature.

## Protocol values and dispatch

A protocol value is an inline, heap-free tagged union:

```text
[ dispatch_table_ptr (8 bytes) ][ inline payload (up to 256 bytes) ]
```

- Assigning an implementing struct to a protocol variable copies the struct into
  the inline payload and sets the dispatch table pointer.
- Dispatching a method is an O(1) indirect call through the dispatch table.
- Protocol values are copied by value and cannot be `nalla`.
- Structs implementing a protocol and their protocol methods must be declared
  **before** the protocol is first used as a type. At least one implementor
  must exist at first use.

## Limits

| Limit | Value |
|---|---|
| Protocols per program | 32 |
| Methods per protocol | 16 |
| Implementors per protocol | 8 |
| Protocol payload | 256 bytes (max 264 bytes total) |
