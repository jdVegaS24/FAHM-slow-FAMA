function [ranking,SINR,Peff] = selectPortsGEPort(H,sigma2,Pmin,criterion)
%Rank-1 implementation of the GEPort backward elimination. One port is turned
%off at a time until Pmin ports remain. Since the elimination is sequential,
%ranking(1:P) is the GEPort selection for any P >= Pmin.
%
%INPUT:
%H         = N x U channel matrix, where the desired user is in the first column
%sigma2    = Noise variance
%Pmin      = Smallest number of selected ports of interest
%criterion = Port to turn off in each iteration:
%            'magnitude': Smallest entry of the dominant eigenvector (default)
%            'loss':      Smallest exact SINR loss
%
%OUTPUT:
%ranking = N x 1 vector with the port indices, sorted by order of relevance
%SINR    = (N-Pmin) x 1 vector with the SINR before each elimination
%Peff    = Effective number of ports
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

if nargin < 4
    criterion = 'magnitude';
end

N = size(H,1);
h = H(:,1);
B = sigma2*eye(N) + H(:,2:end)*H(:,2:end)';

active = (1:N)';
ranking = zeros(N,1);
SINR = zeros(N-Pmin,1);
Peff = effectivePorts(H,sigma2);

for k = N:-1:Pmin+1

    %The dominant generalized eigenvector is proportional to inv(B)*h
    C = chol(B(active,active),'lower');
    v = C'\(C\h(active));
    SINR(N-k+1) = real(h(active)'*v);

    if strcmp(criterion,'loss')
        diagInvB = sum(abs(C\eye(k)).^2,1)';
        [~,weakest] = min(abs(v).^2./diagInvB);
    else
        [~,weakest] = min(abs(v));
    end

    ranking(k) = active(weakest);
    active(weakest) = [];

end

ranking(1:Pmin) = active;
