function Gamma = generateCouplingMatrix(N,W,fc)
%Generate the mutual coupling matrix of a 1D fluid antenna, where the ports are
%modeled as half-wavelength dipoles. The Antenna Toolbox is required. The model
%follows:
%
%D. Dinis and R. Wichman, "s-FAMA-GP: A Low-Complexity Slow FAMA Using
%Interference Interpolation," IEEE Wireless Communications Letters, 2026.
%
%INPUT:
%N  = Number of ports
%W  = Aperture in wavelengths
%fc = Carrier frequency in Hz
%
%OUTPUT:
%Gamma = N x N mutual coupling matrix
%
%This Matlab function was developed to generate simulation results to:
%
%José P. González-Coma, José D. Vega-Sánchez, and F. Javier López-Martínez,
%"Hybrid Multiport Receivers for Slow Fluid Antenna Multiple Access,"
%IEEE Transactions on Communications, Early Access, 2026,
%doi: 10.1109/TCOMM.2026.3768853.
%
%Download article: https://ieeexplore.ieee.org/document/11869629
%
%This is version 1.0 (Last edited: 2026-12-31)
%
%License: This code is licensed under the GPLv2 license. If you in any way
%use this code for research that results in publications, please cite our
%paper as described above.

lambda = 299792458/fc;

%Termination impedance in ohm
ZT = 50;

%Array of dipoles located at the candidate ports
element = dipole('Length',0.5*lambda,'Width',0.015*lambda);
array = linearArray('Element',element,'NumElements',N, ...
    'ElementSpacing',W*lambda/(N-1));

%Impedance matrix obtained from the scattering parameters
S = sparameters(array,fc,ZT).Parameters;
Z = ZT*(eye(N) + S)/(eye(N) - S);

Gamma = ZT*inv(Z + ZT*eye(N));
