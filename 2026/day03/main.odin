package main

import "core:fmt"
import "core:os"
import "core:strings"
import "core:unicode/utf8"

Vector2 :: struct {x, y: int}

has_tree :: proc(forest: ^[dynamic][]rune, p: Vector2) -> bool {
    n := len(forest)
	return 0 <= p.x  && p.x < n && 0 <= p.y  && p.y < n && forest[p.x][p.y] == '#'
}

calculate_all_squares :: proc(forest: ^[dynamic][]rune) -> int {
    squares: int
    n := len(forest)

    for x in 0..<n {
        for y in 0..<n {
            for dx in 1..<n- x {
                for dy in 0..<n - y {
                    p1 := Vector2{x, y}
                    p2 := Vector2{x + dx, y + dy}
                    p3 := Vector2{x - dy, y + dx}
                    p4 := Vector2{x + dx - dy, y + dy + dx}

                    if has_tree(forest, p1) && has_tree(forest, p2) && has_tree(forest, p3) && has_tree(forest, p4) {
                        squares += 1
                    }
                }
            }
        }
    }

    return squares
}

calculate_squares :: proc(forest: ^[dynamic][]rune) -> int {
    squares: int
    n := len(forest[0])

    for x in 0..<n - 1 {
        for y in 0..<n - 1 {
            for z in 0..<n - y - 1 {
                p1 := Vector2{x, y}
                p2 := Vector2{x + z + 1, y}
                p3 := Vector2{x, y + z + 1}
                p4 := Vector2{x + z + 1, y + z + 1}

                if has_tree(forest, p1) && has_tree(forest, p2) && has_tree(forest, p3) && has_tree(forest, p4) {
                    squares += 1
                }
            }
        }
    }

    return squares
}

solve :: proc(filepath: string) -> (int, int) {
    data, err := os.read_entire_file(filepath, context.allocator)
    if err != nil {
        fmt.println("File doesn't exist!")
        return -1, -1
    }
    defer delete(data, context.allocator)

    forest: [dynamic][]rune
    defer delete(forest)
    defer for t in forest do delete(t)

    it := string(data)
    for line in strings.split_lines_iterator(&it) {
        append(&forest, utf8.string_to_runes(line))
    }

    squares := calculate_squares(&forest)
    total_squares := calculate_all_squares(&forest)

    return squares, total_squares
}

main :: proc() {
    x, y := solve("2026/day03/test.txt")
    assert(x == 1)
    x, y = solve("2026/day03/test2.txt")
    assert(x == 1)
    x, y = solve("2026/day03/test3.txt")
    assert(x == 1)
    x, y = solve("2026/day03/test4.txt")
    assert(x == 1)
    x, y = solve("2026/day03/test5.txt")
    assert(x == 2)
    x, y = solve("2026/day03/test6.txt")
    assert(x == 2)
    x, y = solve("2026/day03/test7.txt")
    assert(x == 2)
    x, y = solve("2026/day03/test8.txt")
    assert(x == 2)
    x, y = solve("2026/day03/test9.txt")
    assert(x == 5)
    x, y = solve("2026/day03/test10.txt")
    assert(x == 30)
    x, y = solve("2026/day03/test11.txt")
    assert(y == 1)
    x, y = solve("2026/day03/test12.txt")
    assert(y == 1)
    x, y = solve("2026/day03/test13.txt")
    assert(y == 1)
    x, y = solve("2026/day03/test14.txt")
    assert(y == 1)
    x, y = solve("2026/day03/test15.txt")
    assert(y == 6)
    x, y = solve("2026/day03/test16.txt")
    assert(y == 6)
    x, y = solve("2026/day03/test17.txt")
    assert(y == 5)
    x, y = solve("2026/day03/test18.txt")
    assert(y == 196)
    x, y = solve("2026/day03/input.txt")
    fmt.println("1st part:", x)
    assert(x == 288)
    fmt.println("2nd part:", y)
    assert(y == 1164)
}
