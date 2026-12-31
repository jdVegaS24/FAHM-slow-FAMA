function Hhat = addChannelError(H,NMSEdB)
%Generate imperfect channel estimates by adding independent complex Gaussian
%errors with a given normalized mean-square error (NMSE).
%
%INPUT:
%H      = N x U x nbrOfRealizations matrix with the true channels
%NMSEdB = NMSE of the channel estimates in dB (-Inf: perfect CSI)
%
%OUTPUT:
%Hhat = Channel estimates, with the same dimensions as H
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

sigma2e = 10^(NMSEdB/10)*mean(abs(H).^2,1);
Hhat = H + sqrt(sigma2e/2).*(randn(size(H)) + 1j*randn(size(H)));
