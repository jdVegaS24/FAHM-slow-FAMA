function H = generateChannelRician(nbrOfRealizations,U,N,W,KdB,theta0,phi0,Np)
%Generate realizations of the finite-scatterer Rician channel.
%
%INPUT:
%nbrOfRealizations = Number of channel realizations
%U                 = Number of users
%N                 = Number of ports: scalar (1D) or [N1 N2] (2D)
%W                 = Aperture in wavelengths: scalar (1D) or [W1 W2] (2D)
%KdB               = Rice factor in dB
%theta0, phi0      = Angles of the LoS path
%Np                = Number of scattered paths
%
%OUTPUT:
%H = Matrix with dimension prod(N) x U x nbrOfRealizations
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

%Port positions in wavelengths along each dimension
if isscalar(N)
    x = (0:N-1)'*W/(N-1);
    y = zeros(N,1);
else
    [t1,t2] = ndgrid(0:N(1)-1,0:N(2)-1);
    x = t1(:)*W(1)/(N(1)-1);
    y = t2(:)*W(2)/(N(2)-1);
end

K = 10^(KdB/10);
steeringLoS = exp(-1j*2*pi*(x*sin(theta0)*cos(phi0) + y*cos(theta0)));

H = complex(zeros(numel(x),U,nbrOfRealizations));

for n = 1:nbrOfRealizations
    for u = 1:U

        %LoS path with random phase
        hLoS = sqrt(K/(K+1))*exp(1j*2*pi*rand)*steeringLoS;

        %Scattered paths with isotropic angles of arrival
        cosTheta = 2*rand(1,Np) - 1;
        sinTheta = sqrt(1 - cosTheta.^2);
        phi = 2*pi*rand(1,Np);
        gains = [1 1j]*randn(2,Np)/sqrt(2);

        steering = exp(-1j*2*pi*(x*(sinTheta.*cos(phi)) + y*cosTheta));

        H(:,u,n) = hLoS + steering*gains.'/sqrt(Np*(K+1));

    end
end
