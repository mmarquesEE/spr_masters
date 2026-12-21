#include <cassert>
#include <functional>
#include <math.h>
#include <random>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <windows.h>

#pragma warning ( disable : 4996 ) // functions like strcpy are now deprecated for security reasons


extern "C" {
	int __declspec(dllexport) APIENTRY UserSourceDefinition(double* data);
	int __declspec(dllexport) APIENTRY UserParamNames(char* data);
}

#define PI 3.14159265358979323846

/*
For the call to UserSourceDefinition, the data is stored as follows:

ndata = the number of elements in the array data
data[0]  = the total number of values in the passed data array
data[1]  = x (to be computed by the dll and returned)
data[2]  = y (to be computed by the dll and returned)
data[3]  = z (to be computed by the dll and returned)
data[4]  = l (to be computed by the dll and returned)
data[5]  = m (to be computed by the dll and returned)
data[6]  = n (to be computed by the dll and returned)
data[7]  = relative intensity (to be computed by the dll and returned)
data[8]  = the index of the object the source is inside of

data[20] = wavelength in �m
data[21] = millimeters per unit length (1.0 for mm, 25.4 for inches, 10.0 for cm and 1000.0 for meters)
data[22] = a random number seed
data[30] = parameter 1 from user input
data[31] = parameter 2 from user input
etc... up to data[maxdata] where maxdata = int(data[0])

The DLL must compute data 1 through 7 given the other data,
and return 0 if it works; else return -1
*/


// Get a random point in a circle of radius R, using a uniform spatial distribution
static void GetCircDist(double R, double p1, double p2, double& x, double& y)
{
	double theta = p1 * 2.0 * PI;
	double r = sqrt(p2);

	double st = sin(theta);
	double ct = cos(theta);

	x = R * r * ct;
	y = R * r * st;
}

// Get a random pixel postition with equal probability for all pixel
static void GetRectDist(double Xh, double Yh, double p1, double p2, double& x, double& y)
{
	x = (2 * p1 - 1) * Xh;
	y = (2 * p2 - 1) * Yh;
}

int __declspec(dllexport) APIENTRY UserSourceDefinition(double* data)
{
	int rectPupil = (int)data[30];
	double radius = data[31] / 2.0;
	double X0 = data[32];
	double Y0 = data[33];
	double distance = data[34];
	double Xh = data[35];
	double Yh = data[36];

	std::random_device rd;
	std::mt19937 gen((DWORD)data[22]);
	std::uniform_real_distribution<> dist(0.0, 1.0);

	double x, y = 0.0;

	if (rectPupil)
		GetRectDist(radius, radius, dist(gen), dist(gen), x, y);
	else
		GetCircDist(radius, dist(gen), dist(gen), x, y);

	double X, Y = 0.0;
	GetRectDist(Xh, Yh, dist(gen), dist(gen), X, Y);

	X = X - X0;
	Y = Y - Y0;

	double Dx = X - x;
	double Dy = Y - y;
	double r_mag = sqrt(distance * distance + Dx * Dx + Dy * Dy);

	double L = Dx / r_mag;
	double M = Dy / r_mag;
	double N = distance / r_mag;

	data[1] = x; // X
	data[2] = y; // Y
	data[3] = 0.0; // Z
	data[4] = L; // L
	data[5] = M; // M
	data[6] = N; // N
	data[7] = 1.0; // Relative Intensity

	return 0;
}

/*

For the call to UserSourceDefinition, the data is stored as follows:
data[0] is an integer indicating the number of the parameter whose name should be returned by the function.

*/
int __declspec(dllexport) APIENTRY UserParamNames(char* data)
{
	/* this function returns the name of the parameter requested */
	unsigned int i;
	i = (unsigned int)(unsigned char)data[0];
	strcpy(data, "");
	if (i == 1) strcpy(data, "Rectangular Pupil?");
	if (i == 2) strcpy(data, "Pupil Diameter");
	if (i == 3) strcpy(data, "Offset X");
	if (i == 4) strcpy(data, "Offset Y");
	if (i == 5) strcpy(data, "Distance to Illum. Area");
	if (i == 6) strcpy(data, "Illum. Area. X Half Width");
	if (i == 7) strcpy(data, "Illum. Area. Y Half Width");
	return 0;
}
