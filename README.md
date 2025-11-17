# Zig Point Structure

This project demonstrates a Zig structure for storing point information and saving it to a file with a random name.

## Structure Definition

The `Point` structure stores:
- `x`: x-coordinate (f64)
- `y`: y-coordinate (f64) 
- `z`: z-coordinate (f64) with default value of 0.0

## Features

- Create 2D points with `init(x, y)`
- Create 3D points with `init3D(x, y, z)`
- Calculate distance from origin
- Save point data to a file with a random name

## How to Run

If you have Zig installed, you can run:

```bash
zig build run
```

This will:
1. Create two points (one 2D and one 3D)
2. Calculate their distances from origin
3. Save the point data to a file with a random name like `point_data_1234.txt`

## Files

- `point.zig`: Main source file with the Point structure
- `build.zig`: Build configuration file