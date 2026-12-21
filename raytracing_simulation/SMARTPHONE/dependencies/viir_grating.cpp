#include <windows.h>
#include <stdlib.h>
#include <math.h>
#include <string.h>

// VIIR's parameters
//#define W_DESIGN 0.67 // micrometers
//#define THICKNESS 1.2 // milimeters
//#define YMIN 4.5 // milimeters
//#define YMAX 9.5 // milimeters

#define PI 3.14159265358979323846

#pragma warning ( disable : 4996 )

extern "C" {
	int __declspec(dllexport) APIENTRY UserDiffraction(double* data);
	int __declspec(dllexport) APIENTRY UserParamNames(char* data);
}

BOOL WINAPI DllMain(HANDLE hInst, ULONG ul_reason_for_call, LPVOID lpReserved) {
	switch (ul_reason_for_call) {
	case DLL_PROCESS_ATTACH:
	case DLL_THREAD_ATTACH:
	case DLL_THREAD_DETACH:
	case DLL_PROCESS_DETACH:
		break;
	}
	return TRUE;
}

int __declspec(dllexport) APIENTRY UserDiffraction(double* data)
{
	data[31] = 1;

	double lambda0 = data[51];
	double thickness = data[52];
	double Ymin = data[53];
	double Ymax = data[54];
	int EffApprox = (int)data[55];

	int is_reflection = (int)data[11];

	int crrOrder = (int)data[14];

	double RayPower = 0.0, P = 0.0;
	double dPdY = 0.0, dPdX = 0.0;

	double Y = data[2];
	double lambda = data[10];
	double approachIndex = data[12];
	
	double cosX = data[4];
	//double cosY = data[5];
	double cosZ = data[6];

	if ((is_reflection == 1) && (crrOrder == 1)) {
		
		RayPower = 1.0;

		if ((fabs(Y) >= Ymin) && (fabs(Y) <= Ymax)) {
			if (EffApprox == 1) {
				double cosTheta = fabs(cosZ) / sqrt(1 - cosX * cosX);
				double var = (lambda0 / lambda) * cosTheta - 1;
				double sinc = var != 0.0 ? (sin(PI * var) / (PI * var)) : (1);
				RayPower = sinc * sinc;
			}

			double Period = (Y < 0 ? 1 : -1) * (lambda0 / approachIndex) * sqrt(1 + pow(((2 * thickness) / Y), 2));

			dPdY = crrOrder * lambda / Period;
			P = dPdY * Y;
		}
	}

	data[30] = RayPower;
	data[32] = P;
	data[33] = dPdX;
	data[34] = dPdY;

	return 0;
}

int __declspec(dllexport) APIENTRY UserParamNames(char* data)
{
	/* this function returns the name of the parameter requested */
	int i, start, stop;
	i = (int)data[0];
	start = (int)data[1];
	stop = (int)data[2];
	strcpy(data, "");
	if (i == 1) strcpy(data, "Design Wavelength");
	if (i == 2) strcpy(data, "Substrate Thickness");
	if (i == 3) strcpy(data, "Grating Min. Y");
	if (i == 4) strcpy(data, "Grating Max. Y");
	if (i == 5) strcpy(data, "Efficiency aproximation?");
	return 0;
}

/* the data is stored as follows:
data[0]  = the total number of values in the passed data array
data[1]  = x position
data[2]  = y position
data[3]  = z position
data[4]  = x cosine
data[5]  = y cosine
data[6]  = z cosine
data[7]  = x cosine surface normal
data[8]  = y cosine surface normal
data[9]  = z cosine surface normal
data[10] = wavelength in �m
data[11] = 0 if refractive surface, 1 for reflective. May be set by DLL if data[31] = 1 or 2
data[12] = approach side index
data[13] = exit side index
data[14] = order to be traced now
data[15] = starting order
data[16] = stopping order
data[17] = millimeters per unit length (1.0 for mm, 25.4 for inches, 10.0 for cm and 1000.0 for meters)
data[18] = a random value to use as a seed

data[20] = incident Ex real
data[21] = incident Ex imaginary
data[22] = incident Ey real
data[23] = incident Ey imaginary
data[24] = incident Ez real
data[25] = incident Ez imaginary

data[30] = relative energy (to be computed by the dll and returned)
data[31] = flag = 1 if DLL returns phase and phase derivatives; = 2 if complete output ray data

if the DLL sets data[31] = 1; then the DLL must return the phase and derivative.
if the DLL sets data[31] = 2; then the DLL must return complete ray data.

data 32-34 only need to be computed if the DLL sets data[31] = 1 or 2
data[32] = output phase added to ray
data[33] = derivative of the phase with respect to x
data[34] = derivative of the phase with respect to y

data 35-45 only need to be computed if the DLL sets data[31] = 2
data[35] = output x cosine
data[36] = output y cosine
data[37] = output z cosine

data[40] = output Ex real
data[41] = output Ex imaginary
data[42] = output Ey real
data[43] = output Ey imaginary
data[44] = output Ez real
data[45] = output Ez imaginary

data[51] = input parameter 1 from user
data[52] = input parameter 2 from user
etc... up to data[maxdata] where maxdata = int(data[0])

The DLL must set data 30 and 31 given the other data, and possibly data 32-45.

Return 0 if it works; else return -1.

*/

/* this DLL models a simple straight-line grating that puts equal energy into all diffracted orders */
/* the lines/�m is parameter 1 */