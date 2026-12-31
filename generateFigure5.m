%This Matlab script generates Figure 5 in the paper:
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
nbrOfRealizations = 500;

%Number of users (equal to the number of BS antennas)
U = 2:25;

%Number of selected ports
P = 10;

%Number of ports and aperture (in wavelengths) of the fluid antenna
N = 100;
W = 6;

%Noise variance for the given transmit SNR (in dB)
SNRdB = 5;
sigma2 = 10^(-SNRdB/10);

%Relative threshold and maximum number of active ports per branch in CUMA
rho = 0.4;
Nmax = N;

%Prepare to save simulation results
sumSE = zeros(length(U),4);

%% Go through the different numbers of users
for k = 1:length(U)

    disp(['Number of users ' num2str(k) ' out of ' num2str(length(U))]);

    rng(1);
    Hall = generateChannelRayleigh(nbrOfRealizations,U(k),N,W);
    SE = zeros(nbrOfRealizations,4);

    parfor n = 1:nbrOfRealizations

        H = Hall(:,:,n);

        ranking = selectPortsDC(H,sigma2);
        rankingGE = selectPortsGEPort(H,sigma2,P);

        SE(n,:) = [computeSE(H,sigma2,ranking(1)), ...
            computeSE(H,sigma2,ranking(1:P)), ...
            computeSE_CUMA(H,sigma2,rho,Nmax), ...
            computeSE(H,sigma2,rankingGE(1:P))];

    end

    sumSE(k,:) = U(k)*mean(SE,1);

end

%% Plot simulation results
figure;
plotSchemes(U,sumSE,1:3:length(U));
xlabel('$U$','Interpreter','latex');
ylabel('Sum Spectral Efficiency (bps/Hz)','Interpreter','latex');
xlim([2 25]);
