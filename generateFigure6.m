%This Matlab script generates Figure 6 in the paper:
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

close all;
clear;

addpath('functions');

%Number of channel realizations
nbrOfRealizations = 200;

%Number of users (equal to the number of BS antennas)
U = 6;

%Number of selected ports
P = 2:80;

%Number of ports and aperture (in wavelengths) of the fluid antenna
N = [15 15];
W = [5 5];

%Rice factor (in dB) and number of scattered paths
KdB = 10;
Np = 80;

%Angles of the LoS path
theta0 = pi/2;
phi0 = 0;

%Noise variance for the given transmit SNR (in dB)
SNRdB = 10;
sigma2 = 10^(-SNRdB/10);

%Relative threshold and maximum number of active ports per branch in CUMA
rho = 0.4;
Nmax = 15;

%Prepare to save simulation results
SE = zeros(nbrOfRealizations,length(P),4);

%% Go through all channel realizations
parfor n = 1:nbrOfRealizations

    rng(n);
    H = generateChannelRician(1,U,N,W,KdB,theta0,phi0,Np);

    ranking = selectPortsDC(H,sigma2);
    rankingGE = selectPortsGEPort(H,sigma2,min(P));

    SEn = zeros(length(P),4);
    SEn(:,1) = computeSE(H,sigma2,ranking(1));
    SEn(:,3) = computeSE_CUMA(H,sigma2,rho,Nmax);

    for k = 1:length(P)
        SEn(k,2) = computeSE(H,sigma2,ranking(1:P(k)));
        SEn(k,4) = computeSE(H,sigma2,rankingGE(1:P(k)));
    end

    SE(n,:,:) = SEn;

end

avgSE = squeeze(mean(SE,1));

%% Plot simulation results
figure;
handles = plotSchemes(P,avgSE,1:5:length(P));
set(handles(3),'LineStyle','-.','Marker','none');
xlabel('$P$','Interpreter','latex');
ylabel('Avg. Spectral Efficiency (bps/Hz)','Interpreter','latex');
xlim([2 80]);
