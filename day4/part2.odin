package main

import "core:fmt"
import "core:os"
import "core:strings"

main :: proc() {
    result: int = 0

    file, _ := os.read_entire_file("input.txt")
    lines := strings.split_lines(string(file))
    for {
        prev_result := result
        for y in 0..<len(lines) {
            for x in 0..<len(lines[y]) {
                neighbors := 0
                c := lines[y][x]
                if c == '.' {
                    continue
                }

                for dy in -1..=1 {
                    for dx in -1..=1 {
                        if dy == 0 && dx == 0 {
                            continue
                        }
                        nx := x + dx
                        ny := y + dy
                        if nx < 0 || ny < 0 || ny >= len(lines) || nx >= len(lines[ny]) {
                            continue
                        }
                        if lines[ny][nx] == '@' {
                            neighbors += 1
                        }
                    }
                }

                if neighbors < 4 {
                    result += 1
                    data := transmute([]u8)lines[y]
                    data[x] = '.'
                }
            }
        }
        if result == prev_result {
            break
        }
    }


    fmt.println("result:", result)
}
