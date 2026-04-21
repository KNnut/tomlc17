const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const lib = b.addLibrary(.{
        .linkage = .static,
        .name = "tomlc17",
        .root_module = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
        }),
    });

    const upstream_dep = b.dependency("tomlc17", .{
        .target = target,
        .optimize = optimize,
    });

    lib.root_module.addCSourceFile(.{
        .language = .c,
        .file = upstream_dep.path("src/tomlc17.c"),
    });

    lib.installHeadersDirectory(upstream_dep.path("src"), "", .{ .include_extensions = &.{ ".h", ".hpp" } });
    b.installArtifact(lib);
}
