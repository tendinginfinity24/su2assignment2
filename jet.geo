// Gmsh project - Optimized for Axisymmetric Jet Mixing
SetFactory("OpenCASCADE");

Point(1) = {0, 0, 0, 1.0};
Point(2) = {0.05, 0, 0, 1.0};
Point(3) = {0.15, 0, 0, 1.0};
Point(4) = {0.15, 0.0005, 0, 1.0};
Point(5) = {0.15, 0.025, 0, 1.0};
Point(6) = {0.05, 0.025, 0, 1.0};
Point(7) = {0, 0.025, 0, 1.0};
Point(8) = {0, 0.001, 0, 1.0};
Point(9) = {0, 0.0005, 0, 1.0};
Point(10) = {0.05, 0.0005, 0, 1.0};
Point(11) = {0.05, 0.001, 0, 1.0};

Line(10) = {1, 2};   // Centerline inside nozzle
Line(11) = {2, 3};   // Centerline wake
Line(8)  = {9, 10};  // Inner nozzle wall
Line(14) = {10, 4};  // Shear layer interface
Line(6)  = {8, 11};  // Outer nozzle wall
Line(4)  = {7, 6};   // Top farfield (left side)
Line(3)  = {6, 5};   // Top farfield (right side)

Line(9)  = {1, 9};   // Inlet core
Line(13) = {2, 10};  // Nozzle exit core
Line(1)  = {3, 4};   // Jet outlet core
Line(5)  = {8, 7};   // Inlet outer farfield
Line(7)  = {10, 11}; // Nozzle lip (thickness)
Line(12) = {11, 6};  // Nozzle exit outer
Line(2)  = {4, 5};   // Jet outlet outer

Curve Loop(2) = {10, 13, -8, -9};
Plane Surface(2) = {2};

Curve Loop(4) = {11, 1, -14, -13};
Plane Surface(4) = {4};

Curve Loop(1) = {6, 12, -4, -5};
Plane Surface(1) = {1};

Curve Loop(3) = {14, 2, -3, -12, -7};
Plane Surface(3) = {3};

Physical Curve("inlet", 15) = {9}; 
Physical Curve("farfield", 16) = {5, 4, 3};
Physical Curve("outlet", 17) = {1, 2};
Physical Curve("symmetry", 18) = {10, 11};
Physical Curve("nozzle_wall", 19) = {8, 7, 6}; 
Physical Surface("fluid", 20) = {1, 2, 3, 4};

Transfinite Surface {2} = {1, 2, 10, 9};
Transfinite Surface {4} = {2, 3, 4, 10};
Transfinite Surface {1} = {8, 11, 6, 7};
Transfinite Surface {3} = {10, 4, 5, 6}; 


Transfinite Curve {9, 13, 1} = 30;

Transfinite Curve {7} = 10 ;

Transfinite Curve {12, 5} = 100;

Transfinite Curve {2} = 109;

Transfinite Curve {10, 8, 6, 4} = 100;

Transfinite Curve {11, 14, 3} = 250;

Recombine Surface {1, 2, 3, 4};