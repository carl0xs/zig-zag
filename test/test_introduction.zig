const expect = @import("std").testing.expect;

test "expect addOne adds one to 41" {
    try expect(addOne(41) == 42);
}

test addOne {
    try expect(addOne(41) == 42);
}

fn addOne(number: i32) i32 {
    return number + 1;
}
