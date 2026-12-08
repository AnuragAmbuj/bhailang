# Best practices and memory recommendations

Bhailang gives you direct control over stack values and arena allocations. Follow
these guidelines to keep programs fast, safe, and compact:

1. **Structs are inline stack memory.** Constructing, copying, passing, and
   returning a `dhancha bhai` struct never calls the allocator.
2. **String fields share pointers on copy.** Copying a struct copies its `shabd`
   pointer rather than duplicating the string bytes.
3. **Keep protocol implementors small.** A protocol value reserves
   `8 + largest_implementor` bytes on the stack. Avoid putting a 256-byte struct
   into a protocol alongside tiny implementors.
4. **Watch stack usage in deep recursion.** Every struct/protocol local lives
   for the entire function frame. Prefer small structs or pass only needed
   fields in recursive functions.
5. **Avoid string concatenation in loops.** Each `+` allocates a new string in
   the active arena. Use `buf_new` / `buf_push` and convert once with
   `buf_to_str`.
6. **Use `jagah bhai` for temporary loop allocations.** Everything allocated
   inside the region is reclaimed when the region exits.
7. **Return values from `jagah bhai` with `wapas bhai`.** Returning a struct or
   protocol from a `jagah bhai` block promotes its `shabd` fields into the
   caller's arena. Assigning a struct to an outer variable inside a region does
   not promote it.
8. **Prefer standard library modules (`io`, `paath`, `soochi`, `katara`,
   `naksha`, `samuh`, `jaal`, `tcp`, `udp`) over raw built-ins.** `io.padho`,
   `io.likho`, `io.chhapo`, `paath.*`, and the data-structure/networking
   modules return structured `{ ok, ..., err }` results instead of raw file
   descriptors, panics, or negative errnos.
