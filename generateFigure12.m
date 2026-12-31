%This Matlab script generates Figure 12 in the paper:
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
nbrOfRealizations = 1000;

%Number of users (equal to the number of BS antennas)
U = 5;

%Number of selected ports
P = 8;

%Number of ports and aperture (in wavelengths) of the fluid antenna
N = [11 15 21 26 34 51 68 101];
W = 5;

%Rice factor (in dB) and number of scattered paths
KdB = -20;
Np = 30;

%Angles of the LoS path
theta0 = pi/2;
phi0 = 0;

%Carrier frequency in Hz
fc = 2.73e9;

%Noise variance for the given transmit SNR (in dB)
SNRdB = 15;
sigma2 = 10^(-SNRdB/10);

%Relative threshold and maximum number of active ports per branch in CUMA
rho = 0.4;
Nmax = N;

%Prepare to save simulation results, without (1) and with (2) mutual coupling
avgSE = zeros(length(N),4,2);

%% Go through the different numbers of ports
for k = 1:length(N)

    disp(['Number of ports ' num2str(k) ' out of ' num2str(length(N))]);

    rng(1);
    Hall = generateChannelRician(nbrOfRealizations,U,N(k),W,KdB,theta0,phi0,Np);
    Gamma = generateCouplingMatrix(N(k),W,fc);

    for c = 1:2

        if c == 2
            Hall = pagemtimes(Gamma,Hall);
        end

        %Normalize the average channel gain
        Hall = Hall/sqrt(mean(abs(Hall(:)).^2));

        SE = zeros(nbrOfRealizations,4);

        parfor n = 1:nbrOfRealizations

            H = Hall(:,:,n);

            ranking = selectPortsDC(H,sigma2);
            rankingGE = selectPortsGEPort(H,sigma2,P);

            SE(n,:) = [computeSE(H,sigma2,ranking(1)), ...
                computeSE(H,sigma2,ranking(1:P)), ...
                computeSE_CUMA(H,sigma2,rho,Nmax(k)), ...
                computeSE(H,sigma2,rankingGE(1:P))];

        end

        avgSE(k,:,c) = mean(SE,1);

    end

end

%% Plot simulation results
figure;
plotSchemes(W./(N-1),avgSE(:,:,2),1:length(N),'--');
handles = plotSchemes(W./(N-1),avgSE(:,:,1),1:length(N),'-');
legend(handles);
xlabel('Port spacing ($\lambda$)','Interpreter','latex');
ylabel('Average SE per user (bps/Hz)','Interpreter','latex');
xlim([0.05 0.5]);
