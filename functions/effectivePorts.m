function Peff = effectivePorts(H,sigma2)
%Compute the effective number of ports from the dominant generalized
%eigenvector of the full set of candidate ports.
%
%INPUT:
%H      = N x U channel matrix, where the desired user is in the first column
%sigma2 = Noise variance
%
%OUTPUT:
%Peff = Effective number of ports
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

B = sigma2*eye(size(H,1)) + H(:,2:end)*H(:,2:end)';
v = B\H(:,1);

Peff = sum(abs(v).^2)^2/sum(abs(v).^4);
