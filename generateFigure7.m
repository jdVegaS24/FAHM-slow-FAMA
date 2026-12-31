%This Matlab script generates Figure 7 in the paper:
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
nbrOfRealizations = 50;

%Number of users (equal to the number of BS antennas)
U = 70;

%Number of selected ports
P = [30 60 85];

%Number of ports and aperture (in wavelengths) of the fluid antenna
N = [15 15];
W = [3 3];

%Range of transmit SNR values (in dB)
SNRdB = 5:45;

%Relative threshold and maximum number of active ports per branch in CUMA
rho = 0.4;
Nmax = 15;

%Prepare to save simulation results
avgSE = zeros(length(SNRdB),4,length(P));

%Generate Rayleigh fading channels
rng(1);
Hall = generateChannelRayleigh(nbrOfRealizations,U,N,W);

%% Go through the different SNR values
for k = 1:length(SNRdB)

    disp(['SNR ' num2str(k) ' out of ' num2str(length(SNRdB))]);

    sigma2 = 10^(-SNRdB(k)/10);
    SE = zeros(nbrOfRealizations,4,length(P));

    parfor n = 1:nbrOfRealizations

        H = Hall(:,:,n);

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

    avgSE(k,:,:) = mean(SE,1);

end

%% Compute the dominant SINR during the port elimination at the lowest SNR
sigma2 = 10^(-SNRdB(1)/10);
SINR = zeros(prod(N)-2,nbrOfRealizations);
Peff = zeros(nbrOfRealizations,1);

parfor n = 1:nbrOfRealizations
    [~,SINR(:,n),Peff(n)] = selectPortsGEPort(Hall(:,:,n),sigma2,2,'loss');
end

avgSINR = mean(SINR,2);
elbow = prod(N) - floor(mean(Peff));

%% Plot simulation results
for i = 1:length(P)
    figure;
    plotSchemes(SNRdB,avgSE(:,:,i),1:3:length(SNRdB));
    xlabel('SNR (dB)','Interpreter','latex');
    ylabel('Avg. Spectral Efficiency (bps/Hz)','Interpreter','latex');
    title(['Figure 7(' char('a'+i-1) '): $P=' num2str(P(i)) '$'],'Interpreter','latex');
end

figure;
hold on; box on; grid on;
plot(avgSINR,'LineWidth',2);
plot(elbow,avgSINR(elbow),'ro','MarkerSize',12,'LineWidth',2);
set(gca,'fontsize',16,'TickLabelInterpreter','latex');
xlabel('Number of turned-off ports','Interpreter','latex');
ylabel('Dominant SINR','Interpreter','latex');
legend({'Average SINR','$P_{\mathrm{eff}}$'},'Interpreter','latex','Location','southwest');
title('Figure 7(d)','Interpreter','latex');
