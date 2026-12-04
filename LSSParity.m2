needsPackage "MinimalPrimes";

-- Conca and Welker, Theorem 2.10.
-- The claw has edges 12, 13 and 14. Each generator is a dot product.
clawRing2 = QQ[x_1,y_1,x_2,y_2,x_3,y_3,x_4,y_4];
clawLss2 = ideal(
    x_1*x_2 + y_1*y_2,
    x_1*x_3 + y_1*y_3,
    x_1*x_4 + y_1*y_4
);

clawRing3 = QQ[x_1,y_1,z_1,x_2,y_2,z_2,x_3,y_3,z_3,x_4,y_4,z_4];
clawLss3 = ideal(
    x_1*x_2 + y_1*y_2 + z_1*z_2,
    x_1*x_3 + y_1*y_3 + z_1*z_3,
    x_1*x_4 + y_1*y_4 + z_1*z_4
);

assert(codim clawLss2 == 2);
assert(codim clawLss3 == 3);

print "PASS (Conca–Welker 2.10): the claw's LSS ideal has height 2 in dimension 2 and height 3 in dimension 3.";

-- Kumar, Corollary 3.6.
-- The triangle has edges 12, 23 and 31.
triangleRingQQ = QQ[x_1,y_1,x_2,y_2,x_3,y_3];
triangleLssQQ = ideal(
    x_1*x_2 + y_1*y_2,
    x_2*x_3 + y_2*y_3,
    x_3*x_1 + y_3*y_1
);
triangleParityQQ = ideal(
    x_1*x_2 - y_1*y_2,
    x_2*x_3 - y_2*y_3,
    x_3*x_1 - y_3*y_1
);

-- The square has edges 12, 23, 34 and 41.
use clawRing2;
squareLssQQ = ideal(
    x_1*x_2 + y_1*y_2,
    x_2*x_3 + y_2*y_3,
    x_3*x_4 + y_3*y_4,
    x_4*x_1 + y_4*y_1
);
squareParityQQ = ideal(
    x_1*x_2 - y_1*y_2,
    x_2*x_3 - y_2*y_3,
    x_3*x_4 - y_3*y_4,
    x_4*x_1 - y_4*y_1
);

assert(codim triangleLssQQ == 3 and codim triangleParityQQ == 3);
assert(codim squareLssQQ == 3 and codim squareParityQQ == 3);

print ("PASS (Kumar 3.6): the triangle's LSS and parity ideals both have height 3, with 3 generators. " |
       "The square's both have height 3, with 4 generators.");




-- Kahle, Sarmiento and Windisch, Remark 5.1 and Theorem 5.5.
assert(radical triangleParityQQ == triangleParityQQ);

triangleRingF2 = (ZZ/2)[x_1,y_1,x_2,y_2,x_3,y_3];
triangleParityF2 = ideal(
    x_1*x_2 - y_1*y_2,
    x_2*x_3 - y_2*y_3,
    x_3*x_1 - y_3*y_1
);
f = (x_1-y_1) * y_2 * y_3;
assert(f % triangleParityF2 != 0);
assert(f^2 % triangleParityF2 == 0);

squareRingF2 = (ZZ/2)[x_1,y_1,x_2,y_2,x_3,y_3,x_4,y_4];
squareParityF2 = ideal(
    x_1*x_2 - y_1*y_2,
    x_2*x_3 - y_2*y_3,
    x_3*x_4 - y_3*y_4,
    x_4*x_1 - y_4*y_1
);
assert(radical squareParityF2 == squareParityF2);

print ("PASS (KSW 5.1, 5.5): the triangle's parity ideal is radical over QQ. " |
       "Over ZZ/2 it is not radical, since f is not in the ideal but f^2 is. " |
       "Over ZZ/2 the square's parity ideal is radical.");



-- Herzog, Macchia, Saeedi Madani and Welker, Theorems 1.1 and 1.2.
assert(radical triangleLssQQ == triangleLssQQ);

triangleRingF3 = (ZZ/3)[x_1,y_1,x_2,y_2,x_3,y_3];
triangleLssF3 = ideal(
    x_1*x_2 + y_1*y_2,
    x_2*x_3 + y_2*y_3,
    x_3*x_1 + y_3*y_1
);
assert(radical triangleLssF3 == triangleLssF3);

-- Use the same coordinate rings as the two parity ideals in characteristic 2.
use triangleRingF2;
triangleLssF2 = ideal(
    x_1*x_2 + y_1*y_2,
    x_2*x_3 + y_2*y_3,
    x_3*x_1 + y_3*y_1
);
assert(triangleLssF2 == triangleParityF2);
assert(radical triangleLssF2 != triangleLssF2);

use squareRingF2;
squareLssF2 = ideal(
    x_1*x_2 + y_1*y_2,
    x_2*x_3 + y_2*y_3,
    x_3*x_4 + y_3*y_4,
    x_4*x_1 + y_4*y_1
);
assert(radical squareLssF2 == squareLssF2);

print ("PASS (HMSW 1.1, 1.2): the triangle's LSS ideal is radical over QQ and ZZ/3 but not over ZZ/2. " |
       "The square's LSS ideal is radical over ZZ/2.");



-- Conca and Welker, Example 3.9. The complete graph K4 has all six edges.
k4Ring2 = QQ[x_1,y_1,x_2,y_2,x_3,y_3,x_4,y_4];
k4Lss2 = ideal(
    x_1*x_2 + y_1*y_2,
    x_1*x_3 + y_1*y_3,
    x_1*x_4 + y_1*y_4,
    x_2*x_3 + y_2*y_3,
    x_2*x_4 + y_2*y_4,
    x_3*x_4 + y_3*y_4
);
k4Ring3 = QQ[x_1,y_1,z_1,x_2,y_2,z_2,x_3,y_3,z_3,x_4,y_4,z_4];
k4Lss3 = ideal(
    x_1*x_2 + y_1*y_2 + z_1*z_2,
    x_1*x_3 + y_1*y_3 + z_1*z_3,
    x_1*x_4 + y_1*y_4 + z_1*z_4,
    x_2*x_3 + y_2*y_3 + z_2*z_3,
    x_2*x_4 + y_2*y_4 + z_2*z_4,
    x_3*x_4 + y_3*y_4 + z_3*z_4
);
assert(codim k4Lss2 == 4);
assert(codim k4Lss3 == 6);
assert(radical k4Lss3 == k4Lss3);
assert(not isPrime k4Lss3);

print "PASS (Conca–Welker 3.9): K4's LSS ideal in dimension 3 is a radical complete intersection (height 6) and is not prime.";




-- Kumar, Remark 3.1, and Kahle, Sarmiento and Windisch, Remark 1.2.
-- The path 1-2-3 has parts {1,3} and {2}. Apply substitutions at vertex 2.
pathRing = QQ[x_1,y_1,x_2,y_2,x_3,y_3];
ordinaryPath = ideal(x_1*y_2-x_2*y_1, x_2*y_3-x_3*y_2);
parityPath = ideal(x_1*x_2-y_1*y_2, x_2*x_3-y_2*y_3);
lssPath = ideal(x_1*x_2+y_1*y_2, x_2*x_3+y_2*y_3);
swap = map(pathRing, pathRing, {x_1,y_1,y_2,x_2,x_3,y_3});
signedSwap = map(pathRing, pathRing, {x_1,y_1,y_2,-x_2,x_3,y_3});
assert(swap(ordinaryPath) == parityPath);
assert(signedSwap(ordinaryPath) == lssPath);

print ("PASS (Kumar 3.1, KSW 1.2): on the path 1-2-3, a coordinate change at vertex 2 " |
       "takes the ordinary binomial edge ideal to the parity ideal (swap) and to the LSS ideal (signed swap).");



print "All examples passed! :)";
