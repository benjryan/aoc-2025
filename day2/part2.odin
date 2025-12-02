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
            if l < 2 {
                continue
            }

            for k in 1..=l/2 {
                if l % k != 0 {
                    continue
                }

                rep := true
                for i in 0..<l {
                    if s[i] != s[i % k] {
                        rep = false
                        break
                    }
                }

                if rep {
                    result += n
                    break
                }
            }
        }
    }

    fmt.println("result:", result)
}
