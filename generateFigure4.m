%This Matlab script generates Figure 4 in the paper:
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
U = 5;

%Number of selected ports
P = 2;

%Number of ports and aperture (in wavelengths) of the fluid antenna
N = [15 15];
W = [5 2];

%Rice factor (in dB) and number of scattered paths
KdB = -20;
Np = 1:40;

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
avgSE = zeros(length(Np),4);

%% Go through the different numbers of scattered paths
for k = 1:length(Np)

    disp(['Number of paths ' num2str(k) ' out of ' num2str(length(Np))]);

    SE = zeros(nbrOfRealizations,4);

    parfor n = 1:nbrOfRealizations

        rng(n);
        H = generateChannelRician(1,U,N,W,KdB,theta0,phi0,Np(k));

        ranking = selectPortsDC(H,sigma2);
        rankingGE = selectPortsGEPort(H,sigma2,P);

        SE(n,:) = [computeSE(H,sigma2,ranking(1)), ...
            computeSE(H,sigma2,ranking(1:P)), ...
            computeSE_CUMA(H,sigma2,rho,Nmax), ...
            computeSE(H,sigma2,rankingGE(1:P))];

    end

    avgSE(k,:) = mean(SE,1);

end

%% Plot simulation results
figure;
plotSchemes(Np,avgSE,1:5:length(Np));
xlabel('$N_p$','Interpreter','latex');
ylabel('Avg. Spectral Efficiency (bps/Hz)','Interpreter','latex');
xlim([1 40]);
ylim([0 3.5]);
