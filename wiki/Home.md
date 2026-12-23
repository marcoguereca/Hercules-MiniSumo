# Hércules · Mark 11

El proyecto reúne el [diseño mecánico](../mechanical/Hercules-11-SolidWorks.zip) y un [modelo de tracción diferencial](Modelo.md). El objetivo es relacionar los parámetros de los motores y la geometría de las ruedas con la trayectoria calculada.

## Qué contiene el ensamble

Abre `Assembly_Mark11.SLDASM` manteniendo juntos los archivos del [inventario](../mechanical/parts.txt). Identifica la base inferior, la base de motores, la cuña y el soporte de sensores. Los archivos JS40F y ML1 sirven como referencias geométricas. Su presencia no demuestra una lectura física ni una estrategia de detección.

## Del CAD al modelo

1. Mide la distancia entre los planos medios de ambas ruedas y contrástala con `L = 0.08` m.
2. Mide el diámetro efectivo bajo carga. El CAD identifica la rueda como D30 y el programa usa 29 mm. Un cambio de radio modifica tanto la conversión a velocidad lineal como la inercia calculada.
3. Confirma el motor y la transmisión físicos. El nombre del archivo señala un CoreMotor de JSumo y el script menciona un N20.
4. Conserva la versión de referencia al ensayar otros valores. Registra la masa final del conjunto antes de comparar resultados.

Los modelos CAD no se reconstruyeron en un segundo equipo. La ejecución de Simulink y la calibración del prototipo quedan pendientes. El [simulador de conducción](https://github.com/marcoguereca/MiniSumo-Simulator) es un proyecto relacionado y mantiene su propia implementación.

[Modelo matemático](Modelo.md) · [Volver al proyecto](../README.md)
