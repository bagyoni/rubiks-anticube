$fn = 100;

BIG = 1000;
sphereDia = 60;
dieSize = sphereDia / 3;
cageHoleSize = 15;
cageHoleSpacing = 10;
cageThickness = 2;
keyholeSizes = [3, 8, dieSize];
totalGap = 2.5;
diceGap = 0.5;
cageGap = totalGap - 2 * diceGap;

module die(type) {
    intersection() {
        cube(size = dieSize - diceGap, center = true);
        translate(type * dieSize) {
            sphere(d = sphereDia);
        }
    }
}

module corner() {
    die([-1, -1, -1]);
}

module edge() {
    die([0, -1, -1]);
}

module middle() {
    difference() {
        die([0, 0, -1]);
        cube(keyholeSizes, center = true);
    }
}

module center() {
    die([0, 0, 0]);
}

module cage() {
    difference() {
        sphere(d = sphereDia + 2 * cageThickness + cageGap);
        sphere(d = sphereDia + cageGap);
        mirror([0, 0, 1]) {
            cylinder(d = BIG, h = BIG);
        }
        for (x = [-1, 0, 1], y = [-1, 0, 1], z = [0, 1]) {
            extension = [abs(x), abs(y), abs(z)];
            sizes = ([1, 1, 1] + extension) * cageHoleSize;
            translate([x, y, z] * (dieSize + cageHoleSpacing)) {
                cube(sizes, center = true);
            }
        }
    }
}

cage();