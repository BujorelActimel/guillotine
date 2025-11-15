const std = @import("std");
const print = std.debug.print;

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const args = try std.process.argsAlloc(allocator);
    defer std.process.argsFree(allocator, args);

    if (args.len < 2 or args.len > 3) { // gt [option] command
        printHelp();
        std.process.exit(1);
    }

    if (std.mem.eql(u8, args[1], "help")) {
        printHelp();
        return;
    }
}

fn printHelp() void {
    print("Guillotine - cut their headers off\n", .{});
    print("Usage: gt [options] <command>\n", .{});
    print("Commands:\n", .{});
    print("\tbuild - builds the project with all the C files in the current directory\n", .{});
    print("\trun - same as build command, but also run the project\n", .{});
    print("Options:\n", .{});
    print("\tfile\n", .{});
}
