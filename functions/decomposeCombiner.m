function [F,wBB] = decomposeCombiner(w,nbrOfBits)
%Decompose a combining vector as w = F*wBB, where F contains the unit-modulus
%phase shifts of two RF chains. The decomposition is exact with ideal phase
%shifters and follows Appendix A in:
%
%X. Zhang, A. F. Molisch, and S.-Y. Kung, "Variable-phase-shift-based
%RF-baseband codesign for MIMO antenna selection," IEEE Transactions on Signal
%Processing, vol. 53, no. 11, 2005.
%
%INPUT:
%w         = P x 1 combining vector with non-zero entries
%nbrOfBits = Phase-shifter resolution in bits (Inf: ideal phase shifters)
%
%OUTPUT:
%F   = P x 2 analog combining matrix
%wBB = 2 x 1 digital combining vector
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

amplitude = abs(w);
largest = max(amplitude);
smallest = min(amplitude);

if largest - smallest < 1e-12*largest

    %A single RF chain is sufficient when all entries have equal magnitude
    phases = [angle(w) zeros(size(w))];

else

    cos1 = (amplitude.^2 + largest*smallest)./(amplitude*(largest + smallest));
    cos2 = (amplitude.^2 - largest*smallest)./(amplitude*(largest - smallest));

    phases = [angle(w) - acos(min(cos1,1)), ...
        angle(w) + acos(max(min(cos2,1),-1))];

end

if isinf(nbrOfBits)

    F = exp(1j*phases);
    wBB = [largest + smallest; largest - smallest]/2;

else

    %Quantize to the closest available phase and update the digital combiner
    phaseStep = 2*pi/2^nbrOfBits;
    F = exp(1j*phaseStep*round(phases/phaseStep));
    wBB = pinv(F)*w;

end
