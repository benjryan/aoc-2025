package main

import "core:fmt"
import "core:os"
import "core:strconv"
import "core:strings"

main :: proc() {
    dial: int = 50
    count: int = 0

    file, _ := os.read_entire_file("input.txt")
    file_str := string(file)
    for line in strings.split_lines_iterator(&file_str) {
        delta, _ := strconv.parse_int(line[1:])
        if line[0] == 'R' {
            count += (dial + delta) / 100
            dial = (dial + delta) %% 100
        } else {
            if dial == 0 {
                count += delta / 100
            } else if delta >= dial {
                count += 1 + (delta - dial) / 100
            }
            dial = (dial - delta) %% 100
        }
    }

    fmt.println("count:", count)
}
