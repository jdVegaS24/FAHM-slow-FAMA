function handles = plotSchemes(x,values,markerIndices,lineStyle)
%Plot the curves of slow FAMA, FAHM-DC, CUMA, and FAHM-GEPort in the current
%figure, using the same colors and markers in all the figures.
%
%INPUT:
%x             = Vector with the values on the horizontal axis
%values        = length(x) x 4 matrix with one scheme per column
%markerIndices = Indices of the points with markers (default: all)
%lineStyle     = Line style (default: '-')
%
%OUTPUT:
%handles = 4 x 1 vector with the line handles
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

if nargin < 3
    markerIndices = 1:length(x);
end
if nargin < 4
    lineStyle = '-';
end

colors = [0 0.4470 0.7410; 0.8500 0.3250 0.0980; 0.4660 0.6740 0.1880; 0 0 0];
markers = 'os^*';
names = {'Slow FAMA','FAHM-DC','CUMA','FAHM-GEPort'};

hold on; box on; grid on;

handles = gobjects(4,1);
for s = 1:4
    handles(s) = plot(x,values(:,s),'LineStyle',lineStyle, ...
        'Marker',markers(s),'MarkerIndices',markerIndices,'MarkerSize',8, ...
        'Color',colors(s,:),'LineWidth',2,'DisplayName',names{s});
end

set(gca,'fontsize',16,'TickLabelInterpreter','latex');
legend(handles,'Interpreter','latex','Location','best');
