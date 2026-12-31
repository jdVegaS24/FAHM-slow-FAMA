Hybrid Multiport Receivers for Slow Fluid Antenna Multiple Access
==================

This is a code package related to the following scientific article:

José P. González-Coma, José D. Vega-Sánchez, and F. Javier López-Martínez, "[Hybrid Multiport Receivers for Slow Fluid Antenna Multiple Access](https://ieeexplore.ieee.org/document/11869629)," IEEE Transactions on Communications, Early Access, 2026, doi: [10.1109/TCOMM.2026.3768853](https://doi.org/10.1109/TCOMM.2026.3768853).

The package contains a simulation environment, based on Matlab, that reproduces the numerical results and figures in the article. *We encourage you to also perform reproducible research!*


## Abstract of Article

We propose a novel receiver architecture that preserves the performance benefits of multiport selection in fluid-antenna systems while requiring only a very small number of radio-frequency (RF) chains. The resulting fluid-antenna hybrid multiport (FAHM) receiver effectively decouples port selection from signal combining by integrating a low-complexity analog combining network similar to those used in conventional hybrid multiantenna designs. We develop an effective-port criterion to determine the selected-port dimension before hybrid combining, thereby limiting the performance loss associated with port selection, and then design the hybrid combiner for a given RF-chain budget. The FAHM architecture is evaluated in a multiuser set-up operating under slow fluid-antenna multiple access (FAMA). In this scenario, a FAHM implementation with only 2 RF chains showcases a performance comparable to a fully-digital conventional multiport scheme with a much larger number of RF chains. Additionally, the proposed Rank-1 implementation attains a reduction in average GEPort execution time by about two orders of magnitude.


## Content of Code Package

The article contains 10 simulation figures, numbered from 3 to 12. `generateFigureX.m` generates Figure X. The Matlab functions used by the scripts are in the folder `functions`. Figure 7 requires the Signal Processing Toolbox and Figure 12 requires the Antenna Toolbox. See each file for further documentation.


## Acknowledgements

This work is supported by grant PID2023-149975OB-I00 (COSTUME) funded by MICIU/AEI/10.13039/501100011033 and FEDER/UE, and by grant PICUD-2025-02 (COMTEUM) funded by the Defense University Center at the Spanish Naval Academy. Also, this work is supported by the Universidad San Francisco de Quito through the Poli-Grants Program under Grant 41989.


## License and Referencing

This code package is licensed under the GPLv2 license. If you in any way use this code for research that results in publications, please cite our original article listed above.
