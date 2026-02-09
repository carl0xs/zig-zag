const print = std.debug.print; 
const std = @import("std");
const os = std.os;
const assert = std.debug.assert;

const ExampleErroSet = error{
    ExampleErroVariant, 
};

pub fn main() void {
    const one_plus_one: i32 = 1 + 1;
    print("1 + 1 = {}\n", .{one_plus_one});

    const seven_div_three: f32 = 7.0 + 3.0;
    print("7.0 + 3.0 = {}\n", .{seven_div_three});

    print("{}\n{}\n{}\n", .{
        true and false, 
        true or false, 
        !true
    });

    var optional_value: ?[]const u8 = null;
    assert(optional_value == null);
    
    print("typeof optional_value: {}\nvalue:{?s}\n", .{ @TypeOf(optional_value), optional_value});

    optional_value = "hi";
    assert(optional_value != null);

    print("typeof optional_value 2: {}\nvalue:{?s}\n", .{ @TypeOf(optional_value), optional_value});

    var num_or_error: ExampleErroSet!i32 = ExampleErroSet.ExampleErroVariant;
    
    print("\nerror union 1\ntype: {}\nvalue: {!}\n", .{
        @TypeOf(num_or_error), 
        num_or_error,
    });

    num_or_error = 1234;
    print("\nerror union 2\ntype: {}\nvalue: {!}\n", .{
        @TypeOf(num_or_error), 
        num_or_error,
    });
}
