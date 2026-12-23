% ==========================================
% Parámetros del Robot Mini Sumo Real
% ==========================================

% 1. Datos Físicos del Chasis y Ruedas
M = 0.485;          % Masa total del robot (kg) -> 485 gramos
m_llanta = 0.022;   % Masa de una sola llanta (kg) -> 22 gramos
r = 0.0145;         % Radio de la llanta (metros) -> 29mm diámetro
L = 0.08;           % Distancia entre ruedas (metros)

% 2. Cálculo Automático de Inercia (J)
J_motor = 1e-6;     % Inercia interna estimada del rotor
J_llanta = 0.5 * m_llanta * (r^2);
J_masa = (M * (r^2)) / 2;

J = J_motor + J_llanta + J_masa; % Inercia Total Reflejada (kg.m^2)

% 3. Parámetros Eléctricos del Motor N20
R = 1.875;          % Resistencia de armadura (Ohms)
Kt = 0.119;         % Constante de Torque (N.m/A)
Ke = 0.137;         % Constante Electromotriz (V/(rad/s))

% Numerador y Denominador de la Función de Transferencia para Simulink
num_motor = [Kt];
den_motor = [J*R, Kt*Ke];

% 4. Parámetros del Entorno
R_dohyo = 0.385;    % Radio del dohyo oficial (metros)

disp('Variables reales cargadas con éxito. J calculada.');

% 5. Parámetros del Entorno de Combate
X_rival = 0.2;     % Coordenada X inicial del oponente fantasma (metros)
Y_rival = 0.2;     % Coordenada Y inicial del oponente fantasma (metros)
