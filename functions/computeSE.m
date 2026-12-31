function SE = computeSE(H,sigma2,ports,Hhat)
%Compute the spectral efficiency with SINR-maximizing combining over a given
%set of selected ports.
%
%INPUT:
%H      = N x U channel matrix, where the desired user is in the first column
%sigma2 = Noise variance
%ports  = Indices of the selected ports
%Hhat   = N x U channel estimate used to design the combiner (default: H)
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

if nargin < 4
    Hhat = H;
end

P = numel(ports);

%Combiner designed with the available channel knowledge
w = (sigma2*eye(P) + Hhat(ports,2:end)*Hhat(ports,2:end)')\Hhat(ports,1);

%SINR over the true channel
signal = abs(w'*H(ports,1))^2;
interference = sum(abs(w'*H(ports,2:end)).^2);

SE = log2(1 + signal/(interference + sigma2*norm(w)^2));
