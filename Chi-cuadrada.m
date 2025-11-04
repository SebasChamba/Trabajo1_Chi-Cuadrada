%% ===================== PARTE 1 =====================
% Parámetros base para la simulación
k = 20;              % Grados de libertad (cantidad de normales)
n = 10000;           % Número total de muestras o realizaciones

% Generación manual de la distribución Chi-cuadrado
% Se levantan normales estándar y luego se eleva cada valor al cuadrado
Mnorm = randn(n, k);            % Matriz n x k con normales N(0,1)
chi_samples = sum(Mnorm.^2, 2); % Suma fila a fila → Chi^2 con k grados de libertad

%% Visualización del histograma
figure;
histogram(chi_samples, 'Normalization', 'pdf');
hold on;
title(['Histograma + PDF teórica para Chi-cuadrado con k = ', num2str(k)]);
xlabel('Valor');
ylabel('Densidad');
legend('Histograma simulado');

% Cálculo y trazado de la densidad teórica
xAxis = linspace(0, max(chi_samples), 1000);
pdf_chi = (1/(2^(k/2)*gamma(k/2))) * xAxis.^(k/2 - 1) .* exp(-xAxis/2);
plot(xAxis, pdf_chi, 'r', 'LineWidth', 2);
grid on;
legend('Histograma', 'PDF Teórica');

%% Histograma normalizado manualmente (alternativa)
[nBins, binCenters] = hist(chi_samples, 67);        % Conteo sin normalización
binWidth = binCenters(2) - binCenters(1);          % Ancho de bin
nBins_norm = nBins ./ (n * binWidth);              % Ajuste para PDF

figure;
bar(binCenters, nBins_norm, 1);
hold on;
plot(xAxis, pdf_chi, 'r', 'LineWidth', 2);
title(['Histograma normalizado con PDF - Chi^2(k=', num2str(k), ')']);
xlabel('Valor'); ylabel('Densidad');
grid on;
legend('Histograma normalizado', 'PDF teórica');

%% ===================== PARTE 2 =====================
% Número de variables aleatorias independientes
N = 1000;

% Se generan N conjuntos tridimensionales de normales → Chi^2(k)
Mnorm3D = randn(n, k, N);
X = sum(Mnorm3D.^2, 2);      % Cálculo Chi^2 por cada capa

%% Suma sobre las variables aleatorias (por dimensiones internas)
media_Z1 = N * k;
var_Z1 = 2 * N * k;

Z1 = sum(X, 3); % Suma sobre capas → n valores

figure;
histogram(Z1, 'Normalization', 'pdf');
hold on;

xZ1 = linspace(media_Z1 - 4*sqrt(var_Z1), media_Z1 + 4*sqrt(var_Z1), 1000);
pdfZ1 = (1 / sqrt(2*pi*var_Z1)) * exp(-0.5*((xZ1-media_Z1).^2) / var_Z1);

plot(xZ1, pdfZ1, 'LineWidth', 2);
title(['Suma por variables Chi^2: Media = ', num2str(media_Z1), ...
       ', Var = ', num2str(var_Z1)]);
xlabel('Valor'); ylabel('Densidad');
grid on;

%% Suma a lo largo de las realizaciones (por filas)
media_Z2 = n * k;
var_Z2 = 2 * n * k;

Z2 = sum(X, 1); % N valores, cada uno suma n realizaciones

figure;
histogram(Z2, 'Normalization', 'pdf');
hold on;

xZ2 = linspace(media_Z2 - 4*sqrt(var_Z2), media_Z2 + 4*sqrt(var_Z2), 1000);
pdfZ2 = (1 / sqrt(2*pi*var_Z2)) * exp(-0.5*((xZ2-media_Z2).^2) / var_Z2);

plot(xZ2, pdfZ2, 'LineWidth', 2);
title(['Suma por realizaciones Chi^2: Media = ', num2str(media_Z2), ...
       ', Var = ', num2str(var_Z2)]);
xlabel('Valor'); ylabel('Densidad');
grid on;
