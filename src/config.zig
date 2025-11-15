const std = @import("std");

pub const Compiler = enum {
    gcc,
    clang,
    zig,
    tcc,

    pub fn toString(self: Compiler) []const u8 {
        return switch (self) {
            .gcc => "gcc",
            .clang => "clang",
            .zig => "zig cc",
            .tcc => "tcc",
        };
    }
};

pub const BuildConfig = struct {
    files: []const []const u8,
    compiler: Compiler,
    flags: []const []const u8,

    pub fn format(
        self: BuildConfig,
        writer: anytype,
    ) !void {
        try writer.print("BuildConfig{{\n", .{});

        try writer.print("  compiler: {s}\n", .{self.compiler.toString()});

        if (self.flags.len > 0) {
            try writer.print("  flags: {{\n", .{});
            for (self.flags) |flag| {
                try writer.print("    {s}\n", .{flag});
            }
            try writer.print("  }}\n", .{});
        } else {
            try writer.print("  flags: none\n", .{});
        }

        if (self.files.len > 0) {
            try writer.print("  files: {{\n", .{});
            for (self.files) |file| {
                try writer.print("    {s}\n", .{file});
            }
            try writer.print("  }}\n", .{});
        } else {
            try writer.print("  files: no files/dirs\n", .{});
        }

        try writer.print("}}", .{});
    }
};

pub fn getDefaultConfig() BuildConfig {
    return BuildConfig{
        .files = &[_][]const u8{},
        .compiler = .gcc,
        .flags = &[_][]const u8{ "-O2", "-Wall" },
    };
}

pub fn loadFromFile(allocator: std.mem.Allocator, path: []const u8) !BuildConfig {
    _ = allocator;
    _ = path;
    // TODO: Parse TOML
    return getDefaultConfig();
}
