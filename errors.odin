package errors

import "core:fmt"
import "core:os"

error :: proc(format: string, args: ..any, exit: bool = true, print_location: bool = false, loc := #caller_location) {
    fmt.printf("\033[31m[ERROR]\033[0m: ")
    fmt.fprintf(os.stderr, format, ..args)
    fmt.printf("\n")
    if print_location do fmt.println(loc)
    if exit do os.exit(1)
}

warn :: proc(format: string, args: ..any) {
    fmt.printf("\033[33m[WARN]\033[0m: ")
    fmt.printf(format, ..args)
    fmt.printf("\n")
}

info :: proc(format: string, args: ..any) {
    fmt.printf("\033[36m[INFO]\033[0m: ")
    fmt.printf(format, ..args)
    fmt.printf("\n")
}
