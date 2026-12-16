# math176-mini-project_SAGARINO-LOZANO-JIMENEZ
Ocean Volume Estimation (MATH 176 Mini-Project)

MATLAB implementation comparing the Trapezoidal Double Rule (ocean.m) and Mercator-adjusted Simpson's Double Rule (ocean_simpson.m) for computing ocean water volume from gridded bathymetric data.

List of Files:

> oceanread.m — Main script that runs both methods and prints the volume estimates, runtimes, and relative difference.

> ocean.m — Computes volume using the composite Trapezoidal Double Rule.

> ocean_simpson.m — Computes volume using the composite Simpson's Double Rule with Mercator latitude mapping.

> ocean_data.xyz — Bathymetric grid dataset (longitude, latitude, elevation in meters).


How to Run:

1. Download and extract this repository and make sure all files are in the same folder.

2. Open MatLab and set that folder as your Current Folder.

3. Run oceanread.m in the Command Window in MATLAB:

The Command Window will print the estimated water volumes (km^3), execution times (s), and relative percentage difference for both methods.
Expected output on the dataset (1215606 points):

1215606 points, lon 34.300..35.091, lat -60.250..-60.020

Trapezoid: 5906.272550 km^3  (0.116 s)

Simpson  : 5906.272549 km^3  (0.104 s)

Abs diff : 2.313263e-07 km^3

Rel diff : 3.916621e-09 %


Authors:
Lian C. Jimenez, Karla Christine V. Lozano, Stephanie Sagarino
