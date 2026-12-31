function H = generateChannelRayleigh(nbrOfRealizations,U,N,W)
%Generate realizations of the spatially correlated Rayleigh fading channel.
%Jakes' correlation model is used in the 1D case and Clarke's 3D isotropic
%model in the 2D case.
%
%INPUT:
%nbrOfRealizations = Number of channel realizations
%U                 = Number of users
%N                 = Number of ports: scalar (1D) or [N1 N2] (2D)
%W                 = Aperture in wavelengths: scalar (1D) or [W1 W2] (2D)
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

%Spatial correlation matrix
if isscalar(N)
    R = toeplitz(besselj(0,2*pi*(0:N-1)*W/(N-1)));
else
    [t1,t2] = ndgrid(0:N(1)-1,0:N(2)-1);
    x = t1(:)*W(1)/(N(1)-1);
    y = t2(:)*W(2)/(N(2)-1);
    R = sinc(2*sqrt((x-x').^2 + (y-y').^2));
end

%Square root of the correlation matrix, neglecting tiny eigenvalues
[V,D] = eig(R,'vector');
keep = D > 1e-5;
Rsqrt = V(:,keep)*diag(sqrt(D(keep)));

%Generate the channel realizations
G = (randn(nnz(keep),U*nbrOfRealizations) + 1j*randn(nnz(keep),U*nbrOfRealizations))/sqrt(2);
H = reshape(Rsqrt*G,[prod(N) U nbrOfRealizations]);
