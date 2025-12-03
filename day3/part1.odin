package main

import "core:fmt"
import "core:os"
import "core:strings"

main :: proc() {
    result: int = 0

    file, _ := os.read_entire_file("input.txt")
    file_str := strings.trim_space(string(file))
    for line in strings.split_lines_iterator(&file_str) {
        highest_a: u8
        a_idx: int
        highest_b: u8
        l := len(line)
        for i := 0; i < l-1; i += 1 {
            c := line[i]
            if c > highest_a {
                highest_a = c
                a_idx = i
                if highest_a == '9' {
                    break
                }
            }
        }

        for i := l - 1; i > a_idx; i -= 1 {
            c := line[i]
            if c > highest_b {
                highest_b = c
                if highest_b == '9' {
                    break
                }
            }
        }

        num_a := int(highest_a - '0')
        num_b := int(highest_b - '0')
        result += num_a * 10 + num_b
    }

    fmt.println("result:", result)
}
