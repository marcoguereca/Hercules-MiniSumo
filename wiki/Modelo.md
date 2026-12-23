# Del motor a la trayectoria

El [archivo de parámetros](../model/parameters.m) define la inercia de un motor, la de una rueda y la fracción de masa del chasis reflejada en cada eje. El [modelo de Simulink](../model/FuncionTransferenciaMotor.slx) utiliza `num_motor` y `den_motor` para ambos bloques de motor.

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

El archivo original usa bloques constantes de 0.36 y 0.4. Antes de comparar con recorridos físicos, comprueba sus unidades y cómo representan la excitación de cada motor. Registra velocidad por rueda, distancia recorrida y giro para una misma entrada.

[Índice](Home.md)
