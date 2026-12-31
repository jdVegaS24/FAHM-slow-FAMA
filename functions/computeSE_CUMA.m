function SE = computeSE_CUMA(H,sigma2,rho,Nmax,Hhat)
%Compute the spectral efficiency of compact ultra-massive antenna array (CUMA)
%reception, where the ports are combined with unit weights in the in-phase and
%quadrature branches.
%
%INPUT:
%H      = N x U channel matrix, where the desired user is in the first column
%sigma2 = Noise variance
%rho    = Relative threshold for activating a port, between 0 and 1
%Nmax   = Maximum number of active ports per branch
%Hhat   = N x U channel estimate used to select the ports (default: H)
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

if nargin < 5
    Hhat = H;
end

portsI = selectBranch(real(Hhat(:,1)),rho,Nmax);
portsQ = selectBranch(imag(Hhat(:,1)),rho,Nmax);

combinedI = sum(real(H(portsI,:)),1);
combinedQ = sum(imag(H(portsQ,:)),1);

signal = combinedI(1)^2 + combinedQ(1)^2;
interference = sum(combinedI(2:end).^2) + sum(combinedQ(2:end).^2);
noise = sigma2/2*(numel(portsI) + numel(portsQ));

SE = log2(1 + signal/(interference + noise));

end


function ports = selectBranch(h,rho,Nmax)
%Select the ports with the dominant sign that exceed the relative threshold

if sum(h(h>=0)) > -sum(h(h<0))
    ports = find(h >= 0);
else
    ports = find(h < 0);
end

ports = ports(abs(h(ports)) >= rho*max(abs(h(ports))));

[~,order] = sort(abs(h(ports)),'descend');
ports = ports(order(1:min(Nmax,numel(order))));

end
