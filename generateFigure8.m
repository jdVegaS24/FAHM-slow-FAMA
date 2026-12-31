%This Matlab script generates Figure 8 in the paper:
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
nbrOfRealizations = 100000;

%Number of users (equal to the number of BS antennas)
U = 6;

%Number of selected ports
P = [4 14];

%Number of ports and aperture (in wavelengths) of the fluid antenna
N = [5 5];
W = [2 1];

%Rice factor (in dB) and number of scattered paths
KdB = -10;
Np = 5;

%Angles of the LoS path
theta0 = pi/2;
phi0 = 0;

%Noise variance for the given transmit SNR (in dB)
SNRdB = 15;
sigma2 = 10^(-SNRdB/10);

%Relative threshold and maximum number of active ports per branch in CUMA
rho = 0.4;
Nmax = 5;

%Range of SE thresholds (in bps/Hz)
gamma = 1:0.1:12;

%Prepare to save simulation results
SE = zeros(nbrOfRealizations,4,length(P));

%% Go through all channel realizations
parfor n = 1:nbrOfRealizations

    rng(n);
    H = generateChannelRician(1,U,N,W,KdB,theta0,phi0,Np);

    ranking = selectPortsDC(H,sigma2);
    rankingGE = selectPortsGEPort(H,sigma2,min(P),'loss');

    SEn = zeros(4,length(P));
    SEn(1,:) = computeSE(H,sigma2,ranking(1));
    SEn(3,:) = computeSE_CUMA(H,sigma2,rho,Nmax);

    for i = 1:length(P)
        SEn(2,i) = computeSE(H,sigma2,ranking(1:P(i)));
        SEn(4,i) = computeSE(H,sigma2,rankingGE(1:P(i)));
    end

    SE(n,:,:) = SEn;

end

%Compute the outage probability
outage = zeros(length(gamma),4,length(P));
for k = 1:length(gamma)
    outage(k,:,:) = mean(SE < gamma(k),1);
end

%% Plot simulation results
figure;
plotSchemes(gamma,outage(:,:,2),3:4:length(gamma),':');
handles = plotSchemes(gamma,outage(:,:,1),3:4:length(gamma),'-');
legend(handles);
set(gca,'YScale','log');
xlabel('$\gamma$ (bps/Hz)','Interpreter','latex');
ylabel('Outage Probability','Interpreter','latex');
xlim([1 12]);
ylim([1e-4 1]);
