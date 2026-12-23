# Hércules · Mark 11

A mini sumo robot design that connects chassis geometry to a differential-drive model. Two motor transfer functions estimate wheel speeds. The wheel radius and track width convert those speeds into forward motion and turning rate.

**[Guía en español](wiki/Home.md) · [SolidWorks archive](mechanical/Hercules-11-SolidWorks.zip) · [Simulink model](model/FuncionTransferenciaMotor.slx) · [MATLAB parameters](model/parameters.m)**

<p align="center"><img src="wiki/images/hercules.png" width="360" alt="Mark 11 front wedge, sensor openings and chassis"></p>

## Inspect the model

In MATLAB with Simulink, open the repository root and run the following commands.

```matlab
cd model
run('parameters.m')
open_system('FuncionTransferenciaMotor.slx')
```

The [original Live Script](model/Variabes_y_FT.mlx) and the plain-text parameter file contain the same parameter definitions. Use either one to populate the workspace.

| Model input | Value used | Validation status |
| --- | ---: | --- |
| Chassis mass | 485 g | Parameter from the script |
| Wheel diameter | 29 mm | Compare with the D30 CAD designation |
| Track width | 80 mm | Check against the assembled wheel centers |
| Motor | N20 parameters | Confirm against the CoreMotor model in CAD |

The [model notes](wiki/Modelo.md) give a numerical check for the transfer function. This is a simulation study with calibration pending. The repository includes no embedded controller for a physical Mark 11.

**Marco Güereca** · [Mark 10 Artemis](https://github.com/marcoguereca/Artemis-Modular-Robot) · [Mark series](https://github.com/marcoguereca/TITAN-MiniSumo/blob/main/wiki/Serie-Mark.md) · [Related MiniSumo Simulator](https://github.com/marcoguereca/MiniSumo-Simulator)
