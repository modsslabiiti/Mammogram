function theta_rho_image = rect2polarimage(I);
[r c] = size(I);
[X Y] = meshgrid(-c/2:c/2-1,-r/2:r/2-1);
[theta rho] = cart2pol(X,Y);
P = zeros(size(theta));
rhoRange = linspace(min(rho(:)), max(rho(:)), r);
thetaRange = linspace(min(theta(:)),max(theta(:)), c);
[T, R] = meshgrid(thetaRange, rhoRange);

theta_rho_image = griddata(theta, rho, double(I), T, R);
theta_rho_image(isnan(theta_rho_image))=0;