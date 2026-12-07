package main

import "core:fmt"
import "core:os"
import "core:slice"

WAYPOINT :: enum{O, Y, G, B, V, R}

steps := [6][6]int {
    {6, 1, 2, 3, 4, 5 },
    {5, 6, 1, 2, 3, 4 },
    {4, 5, 6, 1, 2, 3 },
    {3, 4, 5, 6, 1, 2 },
    {2, 3, 4, 5, 6, 1 },
    {1, 2, 3, 4, 5, 6 },
}

step_to_enum :: proc(step: byte) -> WAYPOINT {
    switch step {
    case 'o': return .O
    case 'y': return .Y
    case 'g': return .G
    case 'b': return .B
    case 'v': return .V
    case 'r': return .R
    }
    return .R
}

compare_steps :: proc(step1, step2: byte) -> bool {
    return step_to_enum(step1) > step_to_enum(step2)
}

calculate_distance :: proc(program: ^[]byte) -> int {
    current :u8 = 'r'
    distance := 0

    for i in 0..<len(program) {
        next := program[i]
        distance += steps[step_to_enum(current)][step_to_enum(next)]
        current = next
    }

    return distance
}

solve :: proc(filepath: string) -> (int, int) {
    data, err := os.read_entire_file(filepath, context.allocator)
    if err != nil {
        fmt.println("File doesn't exist!")
        return -1, -1
    }
    defer delete(data, context.allocator)

    data = data[:len(data)-1]
    distance := calculate_distance(&data)

    slice.sort_by(data, compare_steps)
    max_distance := calculate_distance(&data)

    return distance, max_distance
}

main :: proc() {
    x, y:= solve("2026/day02/test.txt")
    assert(x == 16)
    assert(y == 25)
    x, y= solve("2026/day02/test2.txt")
    assert(x == 11)
    assert(y == 31)
    x, y= solve("2026/day02/test3.txt")
    assert(x == 30)
    assert(y == 31)
    x, y= solve("2026/day02/test4.txt")
    assert(x == 35)
    assert(y == 35)
    x, y= solve("2026/day02/test5.txt")
    assert(x == 16)
    assert(y == 32)
    x, y= solve("2026/day02/test6.txt")
    assert(x == 21)
    assert(y == 33)
    x, y= solve("2026/day02/test7.txt")
    assert(x == 37)
    assert(y == 55)
    x, y= solve("2026/day02/test8.txt")
    assert(x == 23)
    assert(y == 103)
    x, y= solve("2026/day02/input.txt")
    fmt.println("1st part:", x)
    assert(x == 3660)
    fmt.println("2nd part:", y)
    assert(y == 6067)
}
