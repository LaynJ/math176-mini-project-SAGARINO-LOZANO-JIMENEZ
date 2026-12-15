function volume = ocean_simpson(x, y, z)
% OCEAN_SIMPSON  Volume of water (km^3) using 2D composite Simpson's rule.
%   Uses the 1/3 rule where possible, and the 3/8 rule on the last
%   3 intervals if the number of intervals is odd.
%   Longitude is assumed uniform; latitude is assumed uniform in the
%   Mercator coordinate u = ln(tan(pi/4 + phi/2)).

R = 6371;                                  % km

% --- Same grid reconstruction as ocean.m -----------------------------
xs = unique(x(:));
ys = unique(y(:));
m1 = numel(xs);  n1 = numel(ys);
if numel(x) ~= m1*n1
    error('Data is not a complete rectangular grid.');
end
[~,ix] = ismember(x(: ) ,xs);
[~,iy] = ismember(y(: ) ,ys);
Z = zeros(m1,n1);
Z(sub2ind([m1 n1],ix,iy)) = z(:);

depth = -Z/1000;                           % km, positive downward

% --- Longitude is uniform; latitude is uniform in Mercator coordinate ---
dxs = diff(xs);
if max(abs(dxs - mean(dxs))) > 1e-3*mean(dxs)
    warning('Longitude grid is not uniformly spaced.');
end
hx = mean(dxs)*pi/180;                     % radians

p  = ys*pi/180;
u  = log(tan(pi/4 + p/2));                 % Mercator latitude
du = diff(u);
if max(abs(du - mean(du))) > 1e-6*mean(du)
    warning('Latitude grid is not uniform in Mercator coordinate.');
end
hu = mean(du);

% dphi = cos(phi) du, so integrand is depth * cos(phi)^2 over u
G = depth .* (cos(p).^2)';                 % m1 x n1

wx = simpsonWeights(m1, hx);
wy = simpsonWeights(n1, hu);

volume = R^2 * (wx' * G * wy);
end

function w = simpsonWeights(n, h)
% Composite Simpson weights for n equally spaced points, spacing h.
N = n - 1;                                 % number of intervals
if N == 1                                  % one interval: trapezoid
    w = [h/2; h/2];
    return
end
w = zeros(n,1);
if mod(N,2) == 0                           % even: pure 1/3 rule
    w = ones(n,1);
    w(2:2:end-1) = 4;
    w(3:2:end-2) = 2;
    w = w*h/3;
else                                       % odd: 1/3 rule + 3/8 on last 3 intervals
    m = n - 3;                             % points 1..m use the 1/3 rule
    if m > 1
        w1 = ones(m,1);
        w1(2:2:end-1) = 4;
        w1(3:2:end-2) = 2;
        w(1:m) = w1*h/3;
    end
    w(m:n) = w(m:n) + (3*h/8)*[1; 3; 3; 1];
end
end