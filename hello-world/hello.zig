const std = @import("std");
const print= std.debug.print;

pub fn main() void {
    print("Hello, World!\n", .{});
}


//Exemple Comments
// A struct for storing a timestamp
const Timestamp = struct {
    // the number of seconds since the epoch
    seconds: i64, 
    // the number of nanoseconds past the second
    nanos: u32, 

    // returns a `Timestamp` struct representing the Unix epoch; that is the 
    // moment of 1970 Jan 1 00:00:00 UTC
    pub fn unixEpoch() Timestamp {
        return Timestamp{
            .seconds = 0, 
            .nanos = 0,
        };
    }
};
