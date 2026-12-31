%This Matlab script generates Figure 11 in the paper:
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
nbrOfRealizations = 300;

%Number of users (equal to the number of BS antennas)
U = 6;

%Number of selected ports
P = 32;

%Number of ports and aperture (in wavelengths) of the fluid antenna
N = [15 15];
W = [5 5];

%Rice factor (in dB) and number of scattered paths
KdB = 10;
Np = 80;

%Angles of the LoS path
theta0 = pi/2;
phi0 = 0;

%Range of transmit SNR values (in dB)
SNRdB = -10:2:20;

%Phase-shifter resolutions (in bits), where Inf is the ideal case
nbrOfBits = [Inf 6 4 3 2 1];

%Relative threshold and maximum number of active ports per branch in CUMA
rho = 0.4;
Nmax = 15;

%Prepare to save simulation results
avgSE = zeros(length(SNRdB),length(nbrOfBits));
avgSE_CUMA = zeros(length(SNRdB),1);

%% Go through the different SNR values
for k = 1:length(SNRdB)

    disp(['SNR ' num2str(k) ' out of ' num2str(length(SNRdB))]);

    sigma2 = 10^(-SNRdB(k)/10);
    SE = zeros(nbrOfRealizations,length(nbrOfBits));
    SE_CUMA = zeros(nbrOfRealizations,1);

    parfor n = 1:nbrOfRealizations

        rng(n);
        H = generateChannelRician(1,U,N,W,KdB,theta0,phi0,Np);

        ranking = selectPortsGEPort(H,sigma2,P);

        SEn = zeros(1,length(nbrOfBits));
        for b = 1:length(nbrOfBits)
            SEn(b) = computeSE_hybrid(H,sigma2,ranking(1:P),nbrOfBits(b));
        end

        SE(n,:) = SEn;
        SE_CUMA(n) = computeSE_CUMA(H,sigma2,rho,Nmax);

    end

    avgSE(k,:) = mean(SE,1);
    avgSE_CUMA(k) = mean(SE_CUMA);

end

%% Plot simulation results
figure;
hold on; box on; grid on;
plot(SNRdB,avgSE(:,1),'k-*','LineWidth',2);
plot(SNRdB,avgSE(:,2),'--s','LineWidth',2,'Color',[0 0.4470 0.7410]);
plot(SNRdB,avgSE(:,3),'-.^','LineWidth',2,'Color',[0.8500 0.3250 0.0980]);
plot(SNRdB,avgSE(:,4),':o','LineWidth',2,'Color',[0.4660 0.6740 0.1880]);
plot(SNRdB,avgSE(:,5),'-d','LineWidth',2,'Color',[0.4940 0.1840 0.5560]);
plot(SNRdB,avgSE(:,6),'--v','LineWidth',2,'Color',[0.9290 0.6940 0.1250]);
plot(SNRdB,avgSE_CUMA,'-v','LineWidth',3,'Color',[0.6350 0.0780 0.1840], ...
    'MarkerFaceColor',[0.6350 0.0780 0.1840]);
set(gca,'fontsize',16,'TickLabelInterpreter','latex');
xlabel('SNR (dB)','Interpreter','latex');
ylabel('Average SE per user (bps/Hz)','Interpreter','latex');
legend({'Ideal PS','6-bit PS','4-bit PS','3-bit PS','2-bit PS','1-bit PS', ...
    'CUMA (no PS)'},'Interpreter','latex','Location','northwest');
