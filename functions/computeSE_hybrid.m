function SE = computeSE_hybrid(H,sigma2,ports,nbrOfBits)
%Compute the spectral efficiency of the FAHM receiver with two RF chains and
%finite-resolution phase shifters. The digital combiner is optimized for the
%quantized analog combiner.
%
%INPUT:
%H         = N x U channel matrix, where the desired user is in the first column
%sigma2    = Noise variance
%ports     = Indices of the selected ports
%nbrOfBits = Phase-shifter resolution in bits (Inf: ideal phase shifters)
%
%OUTPUT:
%SE = Spectral efficiency in bps/Hz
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

h = H(ports,1);
B = sigma2*eye(numel(ports)) + H(ports,2:end)*H(ports,2:end)';

%Analog combiner obtained from the fully digital solution
F = decomposeCombiner(B\h,nbrOfBits);

%SINR-maximizing digital combiner for the given analog combiner
g = F'*h;
SE = log2(1 + real(g'*((F'*B*F)\g)));
