# Hércules · Mark 11

El proyecto reúne el [diseño mecánico](../mechanical/Hercules-11-SolidWorks.zip) y un [modelo de tracción diferencial](Modelo.md). El objetivo es relacionar los parámetros de los motores y la geometría de las ruedas con la trayectoria calculada.

| Ensamble de Hércules | Soporte frontal de sensores |
| --- | --- |
| ![Ensamble de Hércules](images/hercules.png) | ![Soporte frontal de sensores](images/sensor-bracket.png) |

## Qué contiene el ensamble

Abre `Assembly_Mark11.SLDASM` manteniendo juntos los archivos del [inventario](../mechanical/parts.txt). Identifica la base inferior, la base de motores, la cuña y el soporte de sensores. Los archivos JS40F y ML1 sirven como referencias geométricas. Su presencia no demuestra una lectura física ni una estrategia de detección.

| Base inferior | Soporte de motores |
| --- | --- |
| ![Base inferior](images/base.png) | ![Soporte de motores](images/motor-mount.png) |

<p align="center"><img src="images/js40f.png" width="290" alt="Modelo del sensor JS40F"></p>

*Referencia CAD del sensor frontal JS40F. Verifica la altura y el campo de visión respecto de la cuña antes de interpretar detecciones.*

## Del CAD al modelo

![Del motor a la trayectoria](images/arquitectura.svg)

*Recorrido de la señal desde los modelos de ambos motores hasta la posición en planta. [Ver el modelo y sus comparadores](Modelo.md).*

1. Mide la distancia entre los planos medios de ambas ruedas y contrástala con `L = 0.08` m.
2. Mide el diámetro efectivo bajo carga. El CAD identifica la rueda como D30 y el programa usa 29 mm. Un cambio de radio modifica tanto la conversión a velocidad lineal como la inercia calculada.
3. Confirma el motor y la transmisión físicos. El nombre del archivo señala un CoreMotor de JSumo y el script menciona un N20.
4. Conserva la versión de referencia al ensayar otros valores. Registra la masa final del conjunto antes de comparar resultados.

Los modelos CAD no se reconstruyeron en un segundo equipo. La ejecución de Simulink y la calibración del prototipo quedan pendientes. El [simulador de conducción](https://github.com/marcoguereca/MiniSumo-Simulator) es un proyecto relacionado y mantiene su propia implementación.

[Modelo matemático](Modelo.md) · [Volver al proyecto](../README.md)
