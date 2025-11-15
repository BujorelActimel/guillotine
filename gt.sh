#!/bin/bash

zig build
./zig-out/bin/guillotine "$@"
