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
