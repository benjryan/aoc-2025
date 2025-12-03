package main

import "core:fmt"
import "core:os"
import "core:strings"

main :: proc() {
    result: int = 0

    file, _ := os.read_entire_file("input.txt")
    file_str := strings.trim_space(string(file))
    for line in strings.split_lines_iterator(&file_str) {
        l := len(line)
        numbers: [12]u8
        start := 0
        for n := 0; n < 12; n += 1 {
            for i := start; i < l-11+n; i += 1 {
                c := line[i]
                if c > numbers[n] {
                    numbers[n] = c
                    start = i+1
                    if numbers[n] == '9' {
                        break
                    }
                }
            }
        }

        number: int
        for n in numbers {
            number = number * 10 + int(n - '0')
        }
        result += number
    }

    fmt.println("result:", result)
}
