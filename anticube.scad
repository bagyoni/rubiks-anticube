$fn = 100;

sphereDia = 60;
dieSize = sphereDia / 3;
cageHoleSize = 10;
cageHoleSpacing = 5;
cageThickness = 3;
keyholeSizes = [3, 8, dieSize];
totalGap = 2.5;
diceGap = 0.5;
cageGap = totalGap - 2 * diceGap;
cageDia = sphereDia + 2 * cageThickness + cageGap;

module upperHalfPlane() {
    cylinder(d = 1000, h = 1000);
}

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
        union() {
            sphere(d = cageDia);
            raftSize = 30;
            cube([raftSize, raftSize, cageDia], center = true);
        }
        sphere(d = sphereDia + cageGap);
        for (x = [-1, 0, 1], y = [-1, 0, 1], z = [-1, 0, 1]) {
            extension = [abs(x), abs(y), abs(z)];
            sizes = ([1, 1, 1] + extension) * cageHoleSize;
            translate([x, y, z] * (dieSize + cageHoleSpacing)) {
                cube(sizes, center = true);
            }
        }
    }
}

module clipMask() {
    clipHeight = 10;
    clipPinSizes = [2, 5, 3];
    clipPinAdjustmentDeg = 4;
    clipSphereDia = sphereDia + cageThickness + cageGap;
    difference() {
        sphere(d = cageDia);
        sphere(d = clipSphereDia);
        translate([0, 0, clipHeight / 2]) {
            upperHalfPlane();
        }
        for (i = [0 : 7]) {
            adjustment = clipPinAdjustmentDeg * (i % 2 == 0 ? -1 : 1);
            rotate([90, 0, i * 45 + 22.5 + adjustment]) {
                translate([clipSphereDia / 2, 0, 0]) {
                    resize(clipPinSizes) {
                        cylinder(d = 1, h = 1, center = true);
                    }
                }
            }
        }
    }
    translate([0, 0, -clipHeight / 2]) {
        mirror([0, 0, 1]) {
            upperHalfPlane();
        }
    }
}

module halfCage1() {
    mirror([0, 0, 1]) {
        difference() {
            cage();
            clipMask();
        }
    }
}

module halfCage2() {
    intersection() {
        cage();
        clipMask();
    }
}

halfCage2();
