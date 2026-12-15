data = readmatrix('ocean_data.xyz', 'FileType','text', 'Delimiter','\t');
x = data(:,1);  y = data(:,2);  z = data(:,3);

fprintf('%d points, lon %.3f..%.3f, lat %.3f..%.3f\n', ...
        numel(x), min(x), max(x), min(y), max(y));

tic; Vt = ocean(x,y,z);          tT = toc;
tic; Vs = ocean_simpson(x,y,z);  tS = toc;

fprintf('Trapezoid: %.6f km^3  (%.3f s)\n', Vt, tT);
fprintf('Simpson  : %.6f km^3  (%.3f s)\n', Vs, tS);
fprintf('Abs diff : %.6e km^3\n', abs(Vt-Vs));
fprintf('Rel diff : %.6e %%\n', 100*abs(Vt-Vs)/Vs);