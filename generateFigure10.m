%This Matlab script generates Figure 10 in the paper:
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
U = 6;

%Number of selected ports
P = 16;

%Number of ports and aperture (in wavelengths) of the fluid antenna
N = [15 15];
W = [5 5];

%Rice factor (in dB) and number of scattered paths
KdB = -20;
Np = 80;

%Angles of the LoS path
theta0 = pi/2;
phi0 = 0;

%Noise variance for the given transmit SNR (in dB)
SNRdB = 20;
sigma2 = 10^(-SNRdB/10);

%Relative threshold and maximum number of active ports per branch in CUMA
rho = 0.4;
Nmax = prod(N);

%Range of CSI error levels (in dB), where -Inf is perfect CSI
NMSEdB = [-Inf -30:5:-10];

%Prepare to save simulation results
avgSE = zeros(length(NMSEdB),4);

%% Go through the different CSI error levels
for k = 1:length(NMSEdB)

    disp(['CSI error level ' num2str(k) ' out of ' num2str(length(NMSEdB))]);

    SE = zeros(nbrOfRealizations,4);

    parfor n = 1:nbrOfRealizations

        rng(n);
        H = generateChannelRician(1,U,N,W,KdB,theta0,phi0,Np);
        Hhat = addChannelError(H,NMSEdB(k));

        %Design the receivers with the estimate and evaluate the true channel
        ranking = selectPortsDC(Hhat,sigma2);
        rankingGE = selectPortsGEPort(Hhat,sigma2,P);

        SE(n,:) = [computeSE(H,sigma2,ranking(1),Hhat), ...
            computeSE(H,sigma2,ranking(1:P),Hhat), ...
            computeSE_CUMA(H,sigma2,rho,Nmax,Hhat), ...
            computeSE(H,sigma2,rankingGE(1:P),Hhat)];

    end

    avgSE(k,:) = mean(SE,1);

end

%% Plot simulation results
figure;
plotSchemes(NMSEdB(2:end),repmat(avgSE(1,:),length(NMSEdB)-1,1),[],':');
handles = plotSchemes(NMSEdB(2:end),avgSE(2:end,:));
legend(handles);
xlabel('CSI error, NMSE (dB)','Interpreter','latex');
ylabel('Average SE per user (bps/Hz)','Interpreter','latex');
ylim([0 14]);
