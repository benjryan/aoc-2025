package main

import "core:fmt"
import "core:os"
import "core:strconv"
import "core:strings"

main :: proc() {
    result: int = 0

    file, _ := os.read_entire_file("input.txt")
    file_str := strings.trim_space(string(file))
    ranges := strings.split(file_str, ",")
    for r in ranges {
        parts := strings.split(r, "-")
        start, _ := strconv.parse_int(parts[0])
        end, _ := strconv.parse_int(parts[1])
        for n in start..=end {
            s := fmt.tprint(n)
            l := len(s)
            if l % 2 == 0 {
                if s[:l/2] == s[l/2:] {
                    result += n
                }
            }
        }
    }

    fmt.println("result:", result)
}
