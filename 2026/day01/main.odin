package main

import "core:fmt"
import "core:os"
import "core:slice"
import "core:strings"
import "core:strconv"

Item :: struct {
    id: int,
    cnt: int,
}

compare_items :: proc(item1, item2: Item) -> bool {
    return item1.cnt < item2.cnt
}

solve :: proc(filepath: string) -> (int, int) {
    data, err := os.read_entire_file(filepath, context.allocator)
    if err != nil {
        fmt.println("File doesn't exist!")
        return -1, -1
    }
    defer delete(data, context.allocator)

    crate_ids := make([dynamic]int)
    defer delete(crate_ids)

    it := string(data)
    for line in strings.split_lines_iterator(&it) {
        crate_id, _ := strconv.parse_int(line)
        append(&crate_ids, crate_id)
    }
    slice.sort(crate_ids[:])

    crate_items := make([dynamic]Item)
    defer delete(crate_items)

    i := 0
    for i < len(crate_ids) {
        current_item := Item{crate_ids[i], 1}
        i += 1

        for ;  i < len(crate_ids) && current_item.id == crate_ids[i]; i += 1 {
            current_item.cnt += 1
        }

        append(&crate_items, current_item)
    }
    slice.sort_by(crate_items[:], compare_items)

    l := len(crate_items)
    max := crate_items[l - 1].id * crate_items[l - 2].id * crate_items[l - 3].id
    min := crate_items[0].id * crate_items[1].id * crate_items[2].id

    return max, min
}

main :: proc() {
    x, y := solve("2026/day01/test.txt")
    assert(x == 186276)
    assert(y == 193050)
    x, y = solve("2026/day01/input.txt")
    fmt.println("1st part:", x)
    assert(x == 281965740)
    fmt.println("2nd part:", y)
    assert(y == 143638748)
}
