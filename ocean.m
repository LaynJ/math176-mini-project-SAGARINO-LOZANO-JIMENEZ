function volume = ocean(x, y, z)
% OCEAN  Approximate the volume of water (in km^3) under a patch of ocean.
%   volume = ocean(x,y,z)
%   x : longitude in degrees (vector)
%   y : latitude in degrees (vector)
%   z : elevation in meters (vector, negative below sea level)

R = 6371;                                  % mean Earth radius (km)

% --- Rebuild the grid from the three vectors -------------------------
xs = unique(x(:));                         % sorted longitudes
ys = unique(y(:));                         % sorted latitudes
m1 = numel(xs);                            % number of x grid lines
n1 = numel(ys);                            % number of y grid lines

if numel(x) ~= m1*n1
    error('Data is not a complete rectangular grid.');
end

[~,ix] = ismember(x(:),xs);                % column index of each point
[~,iy] = ismember(y(:),ys);                % row index of each point
Z = zeros(m1,n1);
Z(sub2ind([m1 n1],ix,iy)) = z(:);          % Z(i,j) is elevation at (xs(i),ys(j))

%% Converting the Units
depth = -Z/1000;                           % meters -> km, positive downward

lat = (ys(1:end-1) + ys(2:end))/2;         % latitude of each cell's middle
dx  = diff(xs)*(pi/180)*R;                 % x-steps in km at the equator
k   = diff(ys)*(pi/180)*R;                 % y-steps in km

% cell width in km shrinks by cos(latitude), so scale each row
area = dx * (k .* cosd(lat))';             % area of every cell (km^2)

%% Bilinear (trapezoid) volume over each cell
corners = depth(1:end-1,1:end-1) + depth(2:end,1:end-1) ...
        + depth(1:end-1,2:end)   + depth(2:end,2:end);

volume = sum(sum(area .* corners/4));      % total volume in km^3
end