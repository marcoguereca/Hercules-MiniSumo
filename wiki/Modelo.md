# Del motor a la trayectoria

El [archivo de parámetros](../model/parameters.m) define la inercia de un motor, la de una rueda y la fracción de masa del chasis reflejada en cada eje. El [modelo de Simulink](../model/FuncionTransferenciaMotor.slx) utiliza `num_motor` y `den_motor` para ambos bloques de motor.

![Del motor a la trayectoria](images/arquitectura.svg)

*Las dos ramas reciben las velocidades de las ruedas. La orientación calculada en la rama inferior determina cómo se proyecta la velocidad lineal.*

## Comprobación numérica

Con una rueda de 0.022 kg, radio de 0.0145 m, masa de 0.485 kg e inercia de rotor estimada en 0.000001 kg·m², la expresión del script es

$$J=J_{motor}+\frac{1}{2}m_{rueda}r^2+\frac{1}{2}Mr^2$$

La sustitución da **0.000054298375 kg·m²**. Con `R = 1.875`, `Kt = 0.119` y `Ke = 0.137`, la función de transferencia de velocidad angular queda

$$G(s)=\frac{K_t}{JR\,s+K_tK_e}=\frac{0.119}{0.000101809453125\,s+0.016303}$$

La constante de tiempo calculada es aproximadamente 6.24 ms. Es una predicción de este modelo simplificado. Faltan mediciones para comprobarla.

## Movimiento diferencial

Con velocidades angulares derecha e izquierda en rad/s y una distancia entre ruedas de 0.08 m, las relaciones cinemáticas ideales son

$$v=\frac{r}{2}(\omega_D+\omega_I),\qquad \dot{\theta}=\frac{r}{L}(\omega_D-\omega_I)$$

Con entradas iguales y condiciones iniciales simétricas, la orientación debería permanecer constante. Con velocidades iguales de signo opuesto, la velocidad del centro debería anularse. Estas son dos pruebas propuestas para detectar errores de signo o escala.

## Cómo se evalúa la posición

![Vista original del diagrama de bloques de Simulink](images/simulink-original.png)

*Miniatura incluida en el archivo SLX. Para inspeccionar las conexiones a tamaño completo, abre el [modelo de Simulink](../model/FuncionTransferenciaMotor.slx).*

Los bloques de entrada son dos escalones, Vo1 y Vo2. Los valores 0.36 y 0.4 intervienen después de calcular la posición.

| Comparador | Señal evaluada | Uso en el modelo |
| --- | --- | --- |
| Mayor que 0.36 | Distancia al origen | La salida llega al osciloscopio. |
| Menor o igual a 0.4 | Distancia al rival, situado en (0.2, 0.2) | El comparador no tiene una salida conectada a otro bloque en esta versión. |

El primer umbral difiere del radio de 0.385 m definido en el archivo de parámetros. La comparación usa la constante 0.36 directamente. Estas observaciones proceden del diagrama y sus conexiones. No representan una simulación ejecutada.

[Índice](Home.md)
