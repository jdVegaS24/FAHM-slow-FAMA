function ranking = selectPortsDC(H,sigma2)
%Rank the ports by their individual SINR. The first entry is the port used by
%slow FAMA, while the first P entries are the ports selected by FAHM-DC.
%
%INPUT:
%H      = N x U channel matrix, where the desired user is in the first column
%sigma2 = Noise variance
%
%OUTPUT:
%ranking = N x 1 vector with the port indices in descending SINR order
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

signal = abs(H(:,1)).^2;
interference = sum(abs(H(:,2:end)).^2,2);

[~,ranking] = sort(signal./(interference + sigma2),'descend');
