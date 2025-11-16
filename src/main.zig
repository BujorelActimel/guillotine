const std = @import("std");
const config = @import("config.zig");
const print = std.debug.print;

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const args = try std.process.argsAlloc(allocator);
    defer std.process.argsFree(allocator, args);

    if (args.len > 3 or args.len < 2) {
        printHelp();
        std.process.exit(1);
    }

    var buildConfig: config.BuildConfig = config.getDefaultConfig();

    if (args.len == 3) {
        const option = args[2];
        if (std.mem.eql(u8, "file", option)) {
            buildConfig = try config.loadFromFile(allocator, "guillotine.toml");
        } else {
            print("Error: Unknown option `{s}`\n", .{option});
            print("try to run the `help` command", .{});
            std.process.exit(1);
        }
    }

    const command = args[1];

    if (std.mem.eql(u8, "help", command)) {
        printHelp();
        return;
    } else if (std.mem.eql(u8, "build", command)) {
        // TODO
        // generate(config);
        // build(generated);
    } else if (std.mem.eql(u8, "run", command)) {
        // TODO
        // generate(config);
        // build(generated_entry);
        // run(generated_binary);
    } else if (std.mem.eql(u8, "config", command)) {
        print("{f}\n", .{buildConfig});
    } else {
        print("Error: Unknown command `{s}`", .{command});
        std.process.exit(1);
    }
}

fn printHelp() void {
    print("Guillotine - cut their headers off\n\n", .{});
    print("C build system that doesnt use header files\n\n", .{});

    print("Usage:\n", .{});
    print("\tgt <command> [option]\n", .{});

    print("Commands:\n", .{});
    print("\thelp - prints this message\n", .{});
    print("\tbuild - builds the project with the build configuration\n", .{});
    print("\trun - same as build command, but also runs the project\n", .{});
    print("\tconfig - prints the build configuration\n", .{});

    print("Options:\n", .{});
    print("\tfile - set the build configuration as specified in `<root_dir>/guillotine.toml`\n", .{});
}

// TODO
// - integrate tree-sitter
// - load config from file
// - better error handling
// - add generate command
// - regex/wildcards for files in config, for example
// you could have something like `files: src/*.c`
