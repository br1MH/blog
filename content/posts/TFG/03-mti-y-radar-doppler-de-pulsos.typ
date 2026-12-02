#import "@tola/source:0.0.0": tola-meta
#import "@tola-modules/nasapunk:0.0.0": callout, hint, term

#tola-meta((
  title: "[Skolnik 03] MTI y radar Doppler de pulsos",
  date: "2026-12-01",
  summary: "Resumen del capítulo 3 de Introduction to Radar Systems (Skolnik, 3.ª ed.): efecto Doppler, cancelación de clutter con MTI, bancos de filtros, MTD, limitaciones, AMTI y radar Doppler de pulsos.",
  tags: ("radar", "skolnik", "tfg"),
  series: "Skolnik",
  part: 3,
))

#show math.equation: set text(
  font: "STIX Two Math",
)

#set math.equation(numbering: "(1)")

// Convenio de referencias: [L-D] = libro de Skolnik, 3.ª ed., página impresa D
// (la página del PDF es la impresa + 12).

= MTI y radar Doppler de pulsos

== Introducción al radar Doppler y MTI

=== Por qué hace falta el efecto Doppler

El capítulo 2 supuso que el único enemigo de la detección es el ruido del receptor. Un radar real recibe además ecos del entorno natural (tierra, mar y meteoros), que se llaman *clutter* porque "ensucian" la pantalla. Los ecos de clutter pueden superar al de una aeronave en 60 o 70 dB, o más, y si ambos caen en la misma celda de resolución el avión puede quedar sin detectar [L-104] y [L-105]. El método más potente para detectar blancos móviles sobre clutter intenso es aprovechar el *efecto Doppler*, es decir, el cambio de frecuencia del eco causado por la velocidad relativa entre radar y blanco. Todos los radares de defensa aérea de altas prestaciones y todos los radares civiles de control de tráfico aéreo dependen de él [L-104].
// Estas ideas se encuentran en [L-104] y [L-105]

Un radar de pulsos que usa el Doppler para detectar blancos móviles es de uno de dos tipos:

- El radar *MTI* (_moving target indication_) tiene una frecuencia de repetición de pulsos (PRF) lo bastante baja para no tener ambigüedades en distancia (ecuación del capítulo 1 para $R_"un"$), pero sufre muchas ambigüedades en el dominio Doppler.
- El radar *Doppler de pulsos* es el opuesto: su PRF es lo bastante alta para evitar las ambigüedades Doppler, a costa de numerosas ambigüedades en distancia. Existe además una variante de *PRF media* que acepta ambigüedades de los dos tipos (Sec. 3.9).
// Esta clasificación se encuentra en [L-105]

El efecto Doppler tiene otros usos que este capítulo no trata, como el radar CW, el radar de apertura sintética y los radares meteorológicos [L-105].

=== Desplazamiento Doppler

El resultado principal es que un blanco con velocidad radial $v_r$ desplaza la frecuencia del eco una cantidad

$ f_d = (2 v_r) / lambda = (2 v_r f_0) / c, $ <eq-doppler>
// Esta expresión se encuentra en [L-105] (Ecs. 3.2 y 3.3)

con $lambda$ la longitud de onda y $f_0 = c \/ lambda$ la frecuencia del radar. El desplazamiento es positivo si el blanco se acerca y negativo si se aleja. Para una distancia $R$, el camino de ida y vuelta contiene $2 R \/ lambda$ longitudes de onda, cada una de las cuales corresponde a un cambio de fase de $2 pi$ rad, de modo que la fase total es

$ phi = 4 pi R / lambda. $ <eq-fase>
// Esta expresión se encuentra en [L-105] (Ec. 3.1)

Si el blanco se mueve, $R$ cambia con el tiempo, y la derivada de la fase es la frecuencia angular del eco respecto de la portadora:

$ omega_d = (dif phi) / (dif t) = (4 pi) / lambda (dif R) / (dif t) = (4 pi v_r) / lambda = 2 pi f_d. $ <eq-omega-d>
// Esta expresión se encuentra en [L-105] (Ec. 3.2)

Aquí $v_r = dif R \/ dif t$ es la velocidad radial. Si el ángulo entre el vector velocidad del blanco y la línea de visión es $theta$ y $v$ es el módulo de la velocidad, entonces $v_r = v cos(theta)$ [L-105]. Con $f_d$ en Hz, $v_r$ en nudos y $lambda$ en metros, la @eq-doppler adopta la forma numérica

$ f_d ("Hz") = (1.03 v_r ("kt")) / (lambda ("m")) approx 3.43 v_r ("kt") f_0 ("GHz"). $ <eq-doppler-num>
// Esta expresión se encuentra en [L-106] (Ec. 3.4)

La segunda igualdad se comprueba sustituyendo $lambda = 0.3 \/ f_0 ("GHz")$ metros: $1.03 \/ 0.3 = 3.43$. El factor 1.03 es $2 dot 0.5144$, con 0.5144 los metros por segundo que equivale un nudo (comprobación propia). La Fig. 3.2 del libro representa $f_d$ frente a la velocidad radial para las distintas bandas [L-106].

=== Radar CW simple

Conviene empezar por el radar de onda continua (CW) porque muestra la idea con un mínimo de elementos (Fig. 3.3a). Un CW transmite mientras recibe, y sin el desplazamiento Doppler el débil eco no podría separarse de la fuerte señal del transmisor. El transmisor genera una sinusoide de frecuencia $f_0$, el blanco devuelve $f_0 plus.minus f_d$ y una pequeña parte de la señal transmitida que se fuga al receptor sirve de *referencia*. El mezclador multiplica el eco por la fuga y el filtro Doppler deja pasar la frecuencia diferencia. El corte inferior del filtro elimina la fuga y el clutter fijo, y el superior viene dado por la velocidad radial máxima esperada [L-107]. Como se pierde el signo del Doppler en la mezcla, no se sabe si el blanco se acerca o se aleja [L-108].
// Esta explicación se encuentra en [L-107] y [L-108]

=== Radar de pulsos con referencia coherente

No basta con encender y apagar el oscilador del CW para generar pulsos, porque así desaparece la referencia que reconoce el cambio de frecuencia. Una solución es la de la Fig. 3.3b: un oscilador CW estable alimenta un amplificador de potencia que se modula en pulsos, y el mismo oscilador sirve de *referencia coherente* en el receptor, de modo que se conserva la fase del pulso transmitido [L-108].

Con esa referencia se deduce otra vez el Doppler. Si la señal transmitida es $A_t sin(2 pi f_0 t)$, la recibida es $A_r sin[2 pi f_0 (t - T_R)]$ con $T_R = 2 R \/ c$. Para un blanco que se acerca con velocidad radial constante, $R = R_0 - v_r t$, y se tiene

$ v_"rec" &= A_r sin[ 2 pi f_0 (t - (2 (R_0 - v_r t)) / c) ] \
  &= A_r sin[ 2 pi (f_0 + (2 f_0 v_r) / c) t - (4 pi f_0 R_0) / c ]. $ <eq-eco-doppler>
// Esta expresión se encuentra en [L-108] (Ec. 3.5)

La frecuencia recibida difiere de $f_0$ en $2 f_0 v_r \/ c = f_d$, que es la @eq-doppler. Mezclar con la referencia $A_"ref" sin(2 pi f_0 t)$ y extraer la frecuencia diferencia da

$ v_d = A_d cos(2 pi f_d t - (4 pi R_0) / lambda), $ <eq-video-doppler>
// Esta expresión se encuentra en [L-108] (Ec. 3.6)

donde se usó $f_0 lambda = c$. Para un blanco estacionario $f_d = 0$ y la salida es constante (positiva o negativa según la fase), mientras que un blanco móvil produce una salida variable en el tiempo. Ahí está la base del rechazo del clutter: se elimina lo constante y se deja pasar lo que varía [L-108].

Podría pensarse en detectar el Doppler dentro de un solo pulso de anchura $tau$, lo que exige al menos un ciclo de la frecuencia Doppler en el pulso, $f_d tau > 1$. En la detección de aeronaves esto no ocurre, pues $f_d$ es mucho menor que $1 \/ tau$. Con $tau$ del orden de 1 $mu "s"$ y un periodo de repetición del orden de 1 ms, el Doppler solo se aprecia muestreado a la PRF, y hacen falta varios pulsos (Fig. 3.4) [L-109].
// Esta condición se encuentra en [L-109]

=== Resta barrido a barrido y cancelador

Llámese *barrido* (_sweep_) al intervalo entre dos pulsos transmitidos. La salida de un MTI es un vídeo *bipolar*, con valores positivos y negativos. Los ecos fijos de clutter son iguales de barrido en barrido, de modo que restar un barrido del anterior los cancela, mientras que los blancos móviles cambian de amplitud por su Doppler y dejan un residuo sin cancelar (Fig. 3.5) [L-109] y [L-110].

El *cancelador de línea de retardo* realiza esa resta (Fig. 3.6). Se digitaliza la salida del receptor, se almacena en memoria durante un tiempo $T = T_p = 1 \/ f_p$, se resta de la siguiente y se toma el valor absoluto (vídeo unipolar), que va a un D/A para el PPI o a la detección y el seguimiento automáticos. El nombre procede de las antiguas líneas de retardo acústicas analógicas, y se conserva aunque hoy sean memorias digitales [L-110] y [L-111].

=== Diagrama de bloques del MTI

El diagrama de la Fig. 3.7 muestra el MTI con amplificador de potencia. Tres elementos lo distinguen de un radar sin Doppler [L-111] y [L-112]:

- El oscilador local del superheterodino es el #term("stalo")[Oscilador local estable (_stable local oscillator_). Debe ser mucho más estable que el de un radar sin Doppler, porque un cambio de fase entre pulsos deja un residuo de clutter que se confunde con un blanco.].
- Tras la FI, que sigue siendo un filtro adaptado, hay un *detector de fase* en lugar del de amplitud. Combina la señal de FI con la referencia del #term("coho")[Oscilador coherente (_coherent oscillator_): da la referencia con la fase del transmisor. La frecuencia transmitida es la suma de las del stalo y el coho.] y produce la diferencia, que es el Doppler.
- La señal que excita el amplificador se obtiene mezclando stalo y coho, lo que da coherencia con el transmisor y mejor estabilidad que con dos conjuntos de osciladores distintos (parte "receptor-excitador").

El cancelador actúa como un filtro paso alto que separa los ecos Doppler de los blancos móviles de los del clutter estacionario. Para el transmisor se prefiere un amplificador (klistrón o tubo de onda progresiva; el amplificador de campos cruzados es más ruidoso y menos estable; el transistor es estable y no necesita modulador). El magnetrón, un oscilador de fase inicial aleatoria en cada pulso, exige enganchar la fase del coho a una muestra del pulso transmitido, método llamado *coherente en recepción* [L-112].
// Estas explicaciones se encuentran en [L-111] y [L-112]

== Canceladores de línea de retardo

=== Respuesta en frecuencia del cancelador simple

El resultado es que la respuesta en frecuencia del cancelador simple es

$ |H(f)| = 2 |sin(pi f_d T_p)|, $ <eq-h-simple>
// Esta expresión se encuentra en [L-113] (Ec. 3.10), representada en la Fig. 3.8

donde la variable de frecuencia es la frecuencia Doppler $f_d$. Se obtiene restando dos pulsos consecutivos. Con la señal de un blanco a la salida del detector de fase $V_1 = k sin(2 pi f_d t - phi_0)$, siendo $phi_0 = 4 pi R_0 \/ lambda$, el pulso previo está retardado $T_p$:

$ V_2 = k sin[2 pi f_d (t - T_p) - phi_0]. $
// Estas expresiones se encuentran en [L-113] (Ecs. 3.7 y 3.8)

Con la identidad $sin A - sin B = 2 sin((A - B) \/ 2) cos((A + B) \/ 2)$, la salida del cancelador es

$ V = V_1 - V_2 = 2 k sin(pi f_d T_p) cos[ 2 pi f_d (t - T_p / 2) - phi_0 ]. $ <eq-salida-dlc>
// Esta expresión se encuentra en [L-113] (Ec. 3.9)

Es una sinusoide de la misma frecuencia $f_d$ que la entrada, con amplitud $2 k sin(pi f_d T_p)$, y dividir su amplitud entre $k$ da la @eq-h-simple. Un blanco estacionario ($f_d = 0$) se cancela por completo, pero el filtro tiene dos propiedades que limitan su utilidad: también anula las frecuencias Doppler iguales a la PRF y sus armónicos, y el clutter real no es una delta en frecuencia cero sino que tiene un ancho finito, y se cuela por la banda pasante [L-113].

=== Velocidades ciegas

La respuesta es cero si y solo si $sin(pi f_d T_p) = 0$, esto es, si y solo si $f_d$ es un múltiplo entero de la PRF:

$ f_d = (2 v_r) / lambda = n / T_p = n f_p, quad n = 0, 1, 2, ... $ <eq-ciegas-f>
// Esta expresión se encuentra en [L-113] (Ec. 3.11)

Las velocidades radiales con $n >= 1$ son las *velocidades ciegas*, y se obtienen igualando la @eq-ciegas-f con la @eq-doppler:

$ v_n = (n lambda) / (2 T_p) = (n lambda f_p) / 2, quad n = 1, 2, 3, ... $ <eq-ciegas>
// Esta expresión se encuentra en [L-114] (Ec. 3.12)

Normalmente solo importa la primera, ya que las demás son múltiplos enteros de ella. Con $lambda$ en metros, $f_p$ en hertz y la velocidad en nudos,

$ v_1 ("kt") = 0.97 lambda ("m") f_p ("Hz") approx lambda ("m") f_p ("Hz"). $ <eq-ciega-1>
// Esta expresión se encuentra en [L-114] (Ec. 3.13); el factor 0.97 es la mitad de la conversión de m/s a kt (comprobación propia: $0.5 dot 1.944$)

Las velocidades ciegas son un fallo serio, pues cancelan blancos deseables junto con el clutter. Del origen de la @eq-ciegas se deducen cuatro remedios: usar longitudes de onda largas, usar una PRF alta, usar más de una PRF o usar más de una frecuencia RF [L-114] y [L-115].

#callout(kind: "info", title: [CUATRO REMEDIOS FRENTE A LAS VELOCIDADES CIEGAS])[
  *Frecuencia baja.* Para una primera velocidad ciega de 640 kt (aproximadamente Mach 1) y $f_p = 330 "Hz"$ ($R_"un" = 245 "nmi"$), la @eq-ciega-1 da $lambda = 2 "m"$, es decir, 150 MHz (VHF). Allí la resolución en distancia y ángulo es mala (poco ancho de banda y haces anchos), el espectro está saturado (FM, TV) y la cobertura a baja altitud es pobre [L-115].

  *PRF alta.* Con la misma primera velocidad ciega y $lambda = 0.1 "m"$ (3 GHz, banda S), la PRF debería ser 6600 Hz, lo que deja $R_"un" = 12.3 "nmi"$ (comprobación propia: $0.97 dot 0.1 dot 6600 = 640 "kt"$). Es poco para muchos radares, pero es el enfoque del radar Doppler de pulsos [L-115].

  *Varias PRF.* Las velocidades ciegas de una PRF no coinciden con las de otra, y es una técnica muy usada en control de tráfico aéreo. Su desventaja es que no cancela el clutter de varias vueltas [L-115].

  *Varias frecuencias RF.* También desenmascaran velocidades ciegas, pero el cambio de frecuencia necesario suele ser mayor que el posible en las bandas de radar y exige más ancho de banda de sistema [L-115].

  A veces conviene tolerar las velocidades ciegas en lugar de aceptar estas limitaciones [L-115].
]

Las velocidades ciegas aparecen por la naturaleza muestreada de la forma de onda: el muestreo (a la PRF) es lo que causa ambigüedad en la medida del Doppler, igual que causa ambigüedad en la medida de la distancia [L-116].

=== Atenuación de clutter

El segundo defecto del cancelador simple es la atenuación insuficiente del clutter, por el ancho finito de su espectro (movimientos internos, inestabilidades de stalo y coho, imperfecciones del procesador y duración finita de la señal; Sec. 3.7). Se modela el espectro de potencia del clutter como gaussiano:

$ W(f) = W_0 exp( - f^2 / (2 sigma_c^2) ), $ <eq-gauss-clutter>
// Esta expresión se encuentra en [L-116] (Ec. 3.14)

con $W_0$ el valor de pico en $f = 0$ y $sigma_c$ la desviación típica en hertz. También se expresa con $sigma_v$ en m/s, y se relacionan por $sigma_c = 2 sigma_v \/ lambda$ (de la @eq-doppler). La ventaja de $sigma_v$ es que a menudo no depende de la frecuencia, mientras que $sigma_c$ sí [L-116].

La *atenuación de clutter* (CA) es el cociente entre la potencia de clutter a la entrada y a la salida del filtro de respuesta $H(f)$:

$ "CA" = (integral_(-oo)^(oo) W(f) dif f) / (integral_(-oo)^(oo) W(f) |H(f)|^2 dif f). $ <eq-ca>
// Esta expresión se encuentra en [L-117] (Ec. 3.15)

Con la @eq-h-simple se tiene $|H|^2 = 4 sin^2(pi f T_p) = 2 [1 - cos(2 pi f T_p)]$. El valor medio de $cos(2 pi f T_p)$ bajo una gaussiana de desviación $sigma_c$ es $exp(-2 pi^2 sigma_c^2 T_p^2)$, de modo que

$ "CA" = 1 / (2 [ 1 - exp(-2 pi^2 sigma_c^2 T_p^2) ]) approx f_p^2 / (4 pi^2 sigma_c^2), $ <eq-ca-simple>
// Estas expresiones se encuentran en [L-117] (Ecs. 3.16 y 3.17); la aproximación usa $exp(-x) approx 1 - x$ para $x$ pequeño

con $T_p = 1 \/ f_p$ [L-117]. Esta atenuación no basta para la mayoría de los MTI. Con dos canceladores en cascada, la respuesta es el cuadrado de la del simple, $|H(f)| = 4 sin^2(pi f T_p)$ (Fig. 3.10), y abarca menos espectro de clutter, de modo que atenúa más:

$ "CA"_2 approx f_p^4 / (48 pi^4 sigma_c^4). $ <eq-ca-doble>
// Esta expresión se encuentra en [L-117] (Ecs. 3.18 y 3.19)

Para obtenerla se desarrolla $sin^4(pi f T_p) approx (pi f T_p)^4$ con $f$ pequeño y se usa que el momento de cuarto orden de la gaussiana es $3 sigma_c^4$, lo que da $16 pi^4 T_p^4 dot 3 sigma_c^4 = 48 pi^4 sigma_c^4 T_p^4$ (comprobación propia). Se pueden poner más canceladores en cascada, y la respuesta es la potencia $n$-ésima de la del simple [L-117].

=== Factor de mejora MTI

La atenuación de clutter tiene una debilidad: puede hacerse infinita apagando el receptor, lo que elimina también las señales deseadas. El IEEE define por eso el *factor de mejora MTI*: el cociente señal/clutter a la salida del filtro entre el de la entrada, promediado uniformemente sobre todas las velocidades radiales de interés [L-117] y [L-118]:

$ I_f = ("señal/clutter")_"sal" / ("señal/clutter")_"ent" |_(f_d) = C_"ent" / C_"sal" times S_"sal" / S_"ent" |_(f_d) = "CA" times "ganancia media". $ <eq-mejora>
// Esta expresión se encuentra en [L-118] (Ec. 3.20)

La ganancia media sale de promediar $|H(f)|^2$ en frecuencia: 2 para el cancelador simple ($4 sin^2$ promedia 2) y 6 para el doble ($16 sin^4$ promedia 6), por lo que los factores de mejora son

$ I_f ("simple") approx 1 / (2 pi^2 (sigma_c \/ f_p)^2) = lambda^2 / (8 pi^2 (sigma_v \/ f_p)^2), quad I_f ("doble") approx 1 / (8 pi^4 (sigma_c \/ f_p)^4) = lambda^4 / (128 pi^4 (sigma_v \/ f_p)^4). $ <eq-mejora-simple-doble>
// Estas expresiones se encuentran en [L-118] (Ecs. 3.21 y 3.22)

La expresión general para $n$ canceladores en cascada es

$ I_f (n) approx (2^n / n!) ( 1 / (2 pi (sigma_c \/ f_p)) )^(2 n), $ <eq-mejora-n>
// Esta expresión se encuentra en [L-118] (Ec. 3.23)

válida si $sigma_c \/ f_p$ es pequeño, y que también describe el cancelador de $N = n + 1$ pulsos. El cociente $sigma_c \/ f_p$ mide el "espacio Doppler" que ocupa el clutter [L-118]. Por ejemplo, con $sigma_c \/ f_p = 0.001$, la @eq-mejora-simple-doble da $I_f ("doble") approx 10^12 \/ (8 pi^4) = 1.28 dot 10^9$, es decir, 91 dB (cifra que el libro cita en [L-121]).

=== Cancelador de N pulsos y filtro transversal

Dos líneas de retardo en cascada (Fig. 3.11a) tienen la misma respuesta que el *cancelador de tres pulsos* de la Fig. 3.11b, que suma tres pulsos con pesos $+1, -2, +1$. Con entrada $s(t)$ la salida es $s(t) - 2 s(t + T_p) + s(t + 2 T_p)$, igual a $[s(t) - s(t + T_p)] - [s(t + T_p) - s(t + 2 T_p)]$, la del doble cancelador. Para tener una respuesta proporcional a $sin^n(pi f T_p)$ con $N = n + 1$ pulsos, los pesos son los coeficientes del desarrollo binomial de $(1 - x)^n$ con signo alterno:

$ w_i = (-1)^(i - 1) (n!) / ((n - i + 1)! (i - 1)!) = (-1)^(i - 1) binom(n, i - 1), quad i = 1, 2, ..., N. $ <eq-pesos-binomiales>
// Esta expresión se encuentra en [L-119] (Ec. 3.24); ejemplos en [L-118]: $+1, -3, +3, -1$ (cuatro pulsos) y $+1, -4, +6, -4, +1$ (cinco pulsos)

A mayor $N$, mayor atenuación de clutter. El cancelador de la Fig. 3.11b es un *filtro transversal* (no recursivo, de alimentación directa, FIR o de memoria finita), de forma general con $n$ líneas de retardo, toma en cada una y pesos $w_i$ aplicados antes del sumador (Fig. 3.12). Los retardos suelen ser iguales, pero no necesariamente (Sec. 3.3) [L-119] y [L-120].

=== Filtros MTI "óptimos" y recursivos

Con pesos distintos de los binomiales, un filtro transversal puede tener otras respuestas. El filtro MTI "óptimo" es el que maximiza el factor de mejora de la @eq-mejora, o la atenuación de clutter. Una buena aproximación es el transversal con pesos binomiales de signo alterno ($H prop sin^n(pi f T_p)$), y para un espectro gaussiano coincide con el cancelador simple si solo hay una línea de retardo. La diferencia entre el cancelador de tres pulsos y el "óptimo" de tres pulsos es menor de 2 dB (Fig. 3.13). Por eso se toma el filtro binomial como aproximación adecuada, y una o dos líneas de retardo bastan a menudo para el factor de mejora requerido [L-120] y [L-121].

"Óptimo" no significa "el mejor posible", sino el mejor bajo un criterio implícito. Al crecer $n$, la respuesta $H(f)$ se estrecha, rechaza más clutter y detecta menos blancos móviles: tomando el ancho a $-10$ dB como umbral y blancos uniformemente repartidos en Doppler, se rechazan el 20 % de los blancos con dos pulsos, el 38 % con tres y el 48 % con cuatro [L-121]. Una alternativa es un filtro de respuesta casi rectangular, con menos atenuación que el óptimo pero uniforme en la mayor parte posible del espacio Doppler. Houts y Burlage lo logran con un diseño de Chebyshev de 15 pulsos (Fig. 3.14): con $sigma_c \/ f_p = 0.001$, el "óptimo" de cinco pulsos da 85 dB y el Chebyshev de 15 pulsos 52 dB, valores superiores a los necesarios o alcanzables en la práctica por las inestabilidades [L-121] y [L-122]. Con pocos pulsos hay poco que ganar al apartarse de los pesos binomiales [L-122].

Los filtros *recursivos* (IIR) añaden realimentación y, por tanto, polos además de ceros en el plano $z$. Con menos líneas de retardo logran respuestas más parecidas a la rectangular (Fig. 3.17: dos líneas recursivas frente a cuatro no recursivas) [L-122] y [L-123]. Su inconveniente es la mala respuesta transitoria: ecos discretos grandes, interferencia de otro radar, bloqueo deliberado o el inicio de un dwell en un radar de barrido por pasos pueden dar "ringing", y un solo pulso de entrada puede producir de 15 a 30 pulsos de salida. Por eso se evitan en radares militares sometidos a ECM, y se usan en radares meteorológicos Doppler civiles, como NEXRAD (elíptico de cinco polos) y TDWR (elíptico de cuatro polos), que necesitan muescas estrechas en Doppler cero y respuesta plana en la banda pasante [L-123] y [L-124].

== PRF escalonadas

=== Idea y estrategias

Usar varias PRF permite detectar blancos que con una PRF constante caerían en una velocidad ciega. La Fig. 3.18 lo ilustra con dos PRF $f_1$ y $f_2 = 2 f_1 \/ 3$: los nulos de $f_1$ están en $f_1, 2 f_1$ y los de $f_2$ en $f_2, 2 f_2, 3 f_2$, y un blanco solo se pierde cuando coinciden, como en $2 f_1 = 3 f_2$, así que la primera velocidad ciega se duplica. En la práctica no se usan razones tan grandes como 3/2 [L-125]. Las PRF pueden cambiarse (1) de barrido en barrido, (2) de dwell en dwell o (3) de pulso en pulso (PRF *escalonada* o _stagger_). Un *dwell* es el tiempo sobre el blanco, normalmente el que tarda el haz en barrer una anchura de haz o una fracción, y la PRF escalonada ha sido popular en radares de control de tráfico aéreo [L-125] y [L-126].

=== Respuesta y restricciones de diseño

Una PRF escalonada se procesa con un filtro transversal que muestrea el Doppler en instantes no uniformes, con los periodos $T_1, ..., T_n$ entre pulsos. Su respuesta es

$ H(f) = w_0 + w_1 e^(-j 2 pi f T_1) + w_2 e^(-j 2 pi f (T_1 + T_2)) + ... + w_n e^(-j 2 pi f (T_1 + T_2 + ... + T_n)). $ <eq-stagger>
// Esta expresión se encuentra en [L-126] (Ec. 3.25)

La elección de los $n + 1$ pesos y los $n$ periodos está sujeta a restricciones que no pueden cumplirse todas a la vez, de modo que el diseño es un compromiso [L-126]:

+ El periodo mínimo no debe producir ambigüedades en distancia.
+ La secuencia no debe exigir al transmisor un ciclo de trabajo muy variable.
+ El periodo máximo no debe ser demasiado largo, porque las distancias más allá de $R_"un"$ son "tiempo muerto".
+ La respuesta en la banda eliminada debe dar el factor de mejora requerido.
+ El nulo más profundo de la banda pasante (normalmente en la inversa del periodo medio) no debe ser excesivo.
+ El rizado en la banda pasante debe ser mínimo y uniforme.

Aunque el escalonamiento elimina las velocidades ciegas de la PRF constante, aparece una nueva cuando las frecuencias cumplen $n_1 f_1 = n_2 f_2 = ... = n_n f_n$, con los $n_i$ enteros primos relativos. Sea $v_B$ la primera velocidad ciega de una PRF constante con periodo igual al medio $T_"av" = (T_1 + ... + T_n) \/ n$. La razón de la primera velocidad ciega escalonada $v_1$ a $v_B$ es

$ v_1 / v_B = (n_1 + n_2 + ... + n_n) / n. $ <eq-stagger-vb>
// Esta expresión se encuentra en [L-127] (Ec. 3.26)

Se deduce porque $T_i = 1 \/ f_i$ es proporcional a $n_i$, y $v_1 = lambda n_1 f_1 \/ 2$ [L-127]. Shrader obtuvo por búsqueda en ordenador, para un radar de control de tráfico aéreo en ruta, un escalonamiento de cuatro periodos (cinco pulsos, pesos de doble cancelador) con razones $25 : 30 : 27 : 31$ (Fig. 3.20). Se consiguen sumando $-3, +2, -1, +3$ al $v_1 \/ v_B = 28$ deseado, y la @eq-stagger-vb da en realidad $(25 + 30 + 27 + 31) \/ 4 = 28.25$, no 28 [L-127]. Otro ejemplo, para un radar de vigilancia de aeropuerto en banda S, tiene periodos de 876, 961, 830 y 1177 $mu "s"$, y la variante de Zverev con periodos de $plus.minus 15 %$ y $plus.minus 5 %$ del medio tiene un nulo más profundo de 6.6 dB (Figs. 3.21 y 3.22) [L-127] y [L-128].

=== Profundidad del nulo y factor de mejora

El nulo más profundo en la banda pasante depende, según la búsqueda por ordenador de Shrader, sobre todo del cociente $T_"max" \/ T_"min"$ y casi nada del tipo de cancelador ni del número de impactos por haz (Fig. 3.23) [L-129]. Cleetus dio una estimación analítica del factor de mejora máximo, que supone un filtro MTI rectangular ideal:

$ I_"max" approx 1 / (4 pi^2 sigma_c^2 sigma_n^2), $ <eq-imax-stagger>
// Esta expresión se encuentra en [L-129] (Ec. 3.27)

donde $sigma_c^2$ es la varianza del espectro gaussiano de clutter y $sigma_n^2$ el valor cuadrático medio de $epsilon_i = T_i - T_"av"$ (la dispersión de los periodos). Solo depende de esa dispersión y no del número de pulsos [L-129]. Para el nulo, Cleetus da

$ "profundidad del nulo" = 40 ( sigma_n / T_"av" )^2, $ <eq-nulo>
// Esta expresión se encuentra en [L-130] (Ec. 3.28), tal como se imprime

válida para $sigma_n \/ T_"av"$ menor de unos 0.09, y que a valores mayores sube despacio y tiende a cero hacia 0.3. La @eq-imax-stagger y la @eq-nulo dependen de la misma varianza $sigma_n^2$, de modo que el nulo y el factor de mejora no pueden elegirse de forma independiente [L-130].

#callout(kind: "warning", title: [COMPROBACIÓN DE LA ECUACIÓN DEL NULO])[
  Al evaluar la @eq-nulo en $sigma_n \/ T_"av" = 0.09$, el valor que resulta es $40 dot 0.09^2 = 0.32$, y no los 5 dB que el texto del libro asocia a ese límite. La discrepancia puede deberse a una errata del libro o a cómo se define allí la profundidad (comprobación propia). Conviene consultar el artículo de Cleetus antes de usar la expresión [L-130].
]

Shrader da también una expresión empírica para el factor de mejora en función del número de pulsos por haz $n_B$ (el ancho del espectro de clutter lo fija sobre todo la modulación de barrido de la antena):

$ I = [ (2.5 n_B) / (T_"max" \/ T_"min" - 1) ]^2. $ <eq-shrader>
// Esta expresión se encuentra en [L-130] (Ec. 3.29)

Con cuatro hipótesis gruesas (el libro las enumera: $n_B approx t_0 \/ T_"av"$, sustitución de la dispersión por barrido de la Ec. 3.45, un espectro de clutter $sigma_c$ general y periodos uniformemente distribuidos con $sigma_n = (T_"max" - T_"min") \/ (2 sqrt(3))$) se llega a

$ I = ( 1 / (5.22 sigma_c sigma_n) T_"min" / T_"av" )^2, $ <eq-shrader-2>
// Esta expresión se encuentra en [L-130] (Ec. 3.30)

que se parece a la @eq-imax-stagger y es idéntica si $T_"av" \/ T_"min" = 2 pi \/ 5.22 approx 1.2$ [L-130].

=== Comparación de los tres métodos

La PRF escalonada pulso a pulso aumenta mucho la velocidad ciega, no deja grandes regiones del espacio Doppler sin detección (como las de un cancelador doble o triple) y su diseño es más simple que el de un filtro recursivo, porque no tiene realimentación ni mal transitorio. Como inconvenientes, degrada ligeramente el factor de mejora al repartir energía de clutter por el espacio Doppler, hace más difícil estabilizar el transmisor y no cancela el clutter de varias vueltas. Por eso muchos radares con escalonamiento tienen disponible una PRF constante para las direcciones donde se encuentra ese clutter [L-130] y [L-131].

Cambiar la PRF de barrido en barrido es más fácil de implementar y cancela el clutter de varias vueltas, pero tarda más de un barrido en desenmascarar las velocidades ciegas y rara vez se usan más de dos PRF, por lo que reduce menos las velocidades ciegas. El cambio de dwell en dwell tiene ventajas parecidas y desenmascara antes, y con dwells de media anchura de haz se ha usado con procesado de banco de filtros, como en el MTD [L-131].

== Bancos de filtros Doppler

=== Idea y ventajas

Un *banco de filtros Doppler* es un conjunto de filtros contiguos cuyas bandas pasantes cubren el espacio Doppler (Fig. 3.24). Frente a un cancelador, que solo separa "cero" de "no cero", tiene tres ventajas: separa varios blancos móviles entre sí y del clutter móvil (lluvia o aves con Doppler no nulo), mide la velocidad radial (posiblemente ambigua, y se resuelve cambiando la PRF) y, al ser estrechos, dejan pasar menos ruido y dan integración coherente. Esto último rara vez es el motivo principal, porque la ganancia de integrar coherentemente $n$ pulsos no es mucho mayor que la no coherente si $n$ no es grande. A cambio, el banco es más complejo, tiene más dificultad para lograr lóbulos laterales bajos y necesita muchos pulsos [L-131] y [L-132].

=== Implementación con un filtro transversal

Un filtro transversal de $N$ tomas ($N - 1$ líneas de retardo $T = 1 \/ f_p$) con pesos complejos de amplitud y fase puede formar $N$ filtros contiguos, que cubren de 0 a $f_p$ (o de $-f_p \/ 2$ a $f_p \/ 2$). Los pesos del filtro $k$ son

$ w_(i k) = exp( j (2 pi i k) / N ), quad i = 1, ..., N, quad k = 0, ..., N - 1, $ <eq-pesos-banco>
// Esta expresión se encuentra en [L-132] (Ec. 3.31)

con $i$ el índice de toma. Con $N = 8$, el filtro $k = 0$ tiene fase 0 en todas las tomas, el filtro $k = 1$ tiene fases $0, 45°, 90°, ..., 315°$ y los siguientes tienen múltiplos de esa fase módulo 360°. La respuesta al impulso y la respuesta en frecuencia son

$ h_k (t) = sum_(i = 1)^N delta(t - (i - 1) T) exp( j (2 pi i k) / N ), quad H_k (f) = sum_(i = 1)^N exp( - j 2 pi (i - 1) f T ) exp( j (2 pi i k) / N ). $ <eq-hk>
// Estas expresiones se encuentran en [L-132] (Ecs. 3.32 y 3.33)

La suma es una serie geométrica, y su módulo es

$ |H_k (f)| = | sin[ pi N (f T - k \/ N) ] / sin[ pi (f T - k \/ N) ] |. $ <eq-hk-mod>
// Esta expresión se encuentra en [L-132] (Ec. 3.34)

El pico vale $N$ cuando $f T - k \/ N$ es un entero (por la regla de L'Hôpital), y los nulos aparecen cuando se anula el numerador y no el denominador. La anchura del lóbulo principal entre primeros ceros es $2 \/ (N T)$ y a media potencia es aproximadamente $0.9 \/ (N T)$ [L-133]. El filtro $k = 0$ tiene el pico en $f = 0$ y en los armónicos de la PRF, y es el que recibe el clutter, no el que lo rechaza. Con pesos de amplitud iguales, los primeros nulos de cada filtro coinciden con los picos de los adyacentes [L-133].

Un banco de $N$ filtros desde $N$ tomas necesita del orden de $(N - 1)^2$ multiplicaciones (equivalente a una DFT), y se reduce con una FFT si $N$ es potencia de 2 (por ejemplo, $N = 8$). Andrews (Fig. 3.26) mostró que el factor de mejora medio de un banco uniforme de ocho pulsos es parecido al de un cancelador de dos pulsos, y menor que el de uno de tres, porque los lóbulos laterales de $(sin x) \/ x$ están solo 13.2 dB bajo el pico [L-133] y [L-134].

=== Reducción de los lóbulos laterales

Se reducen con pesos de amplitud además de fase. Con pocos pulsos en el intervalo de procesado coherente (unos seis) se usan procedimientos empíricos, y con más se diseña por el criterio de Chebyshev (todos los lóbulos laterales iguales y anchura mínima entre nulos para un nivel dado, como en las antenas Dolph-Chebyshev). Bajar los lóbulos ensancha el lóbulo principal y reduce el pico, pero también la pérdida por cruce entre filtros. Para lóbulos de $-68 "dB"$ la anchura entre nulos es 3.5 veces la de media potencia, y el pico baja 2.1 dB respecto de pesos uniformes. Para reducir aún más el clutter en los filtros cercanos a $f = 0$ y a los armónicos de la PRF se pone un cancelador de tres pulsos delante del banco (Fig. 3.27) [L-134] y [L-135].

== Procesado MTI digital

=== Ventajas y fases ciegas

Los canceladores se diseñaron con líneas de retardo acústicas analógicas (rara vez más de dos), pero desde 1970 la memoria digital permite retardos arbitrarios y muchos pulsos. El procesado digital aporta compensación de las *fases ciegas*, mayor margen dinámico, ausencia de variación del retardo con la temperatura, retardo síncrono con la PRF y flexibilidad por programación [L-136].

Una *fase ciega* es una pérdida distinta de la velocidad ciega: con un solo detector de fase y un solo canal, la señal Doppler puede muestrearse siempre en el mismo punto del ciclo y dar muestras nulas o pequeñas (Fig. 3.28), lo que hace perder hasta la mitad de la energía o toda ella. Se recupera con un segundo canal idéntico con la referencia del coho desfasada 90°: lo que se pierde en el canal en fase ($I$) se recupera en el de cuadratura ($Q$), y la combinación de ambos da una salida uniforme. En un caso especial, $f_p = 2 f_d$ (que no es velocidad ciega) y muestreo en los cruces por cero de $I$, la salida de $I$ es nula pero la de $Q$ se muestrea en los picos y es máxima [L-137]. Tomando el módulo $sqrt(I^2 + Q^2)$ de las salidas, o una aproximación sencilla, se obtiene un vídeo sin pérdidas por fase. Con un solo canal, la pérdida por fase ciega para un blanco no fluctuante es de 2.8 dB con $P_d = 0.5$ y de 13.7 dB con $P_d = 0.9$, y con la complejidad ya no un problema en digital se emplean siempre los dos canales [L-138] a [L-141].

=== Cuantificación y rango dinámico

Los canales se digitalizan con conversores A/D, y la cuantificación limita el factor de mejora. Si el error de cuantificación es independiente de pulso a pulso (ruido eficaz mayor que un escalón), el límite del factor de mejora para un conversor de $N$ bits es, según Shrader y Gregers-Hansen,

$ I_Q = 20 log_10 [ (2^N - 1) sqrt(0.75) ] "dB", $ <eq-cuantificacion>
// Esta expresión se encuentra en [L-139] (Ec. 3.35); la forma exacta procede del OCR y no se verificó sobre la imagen

lo que equivale a unos 6 dB por bit; con 10 bits da $20 log_10 (1023 sqrt(0.75)) = 59.0 "dB"$ (comprobación propia), cerca de los 60 dB del libro, y en la práctica hace falta algún bit más [L-139]. El *rango dinámico* (cociente de potencias) con $N$ bits (incluido el bit de signo) y $k$ el cociente entre el ruido eficaz y el escalón de cuantificación es

$ "rango dinámico" = 2^(2 N - 3) / k^2. $ <eq-rango-dinamico>
// Esta expresión se encuentra en [L-140] (Ec. 3.36)

Con $k = 2$ y $N = 10$ resultan $2^17 \/ 4$, es decir, 45.2 dB (comprobación propia: $10 log_10 32768 = 45.2$), unos 15 dB menos que el límite de 60 dB, de modo que el rango dinámico, y no la cuantificación, puede limitar el factor de mejora [L-140].

Otras limitaciones del procesado digital son el desajuste de fase distinto de 90° entre las referencias $I$ y $Q$, el desequilibrio de ganancia y fase entre canales, la fluctuación temporal (_jitter_) del muestreo, la no linealidad del A/D y la pérdida por solape en distancia. Un remedio es el procesado de un solo canal con conversión descendente digital, en el que se muestrea a cuatro veces el ancho de banda y se obtienen $I$ y $Q$ digitalmente (Rader), con errores de fase un orden de magnitud menores [L-140] y [L-141].

== Detector de blancos móviles (MTD)

=== Resultado y contexto

El *detector de blancos móviles* (MTD) se desarrolló en el MIT Lincoln Laboratory para los radares de vigilancia de aeropuerto (ASR, 60 nmi) y supuso un avance significativo. Combina un banco de filtros, un cancelador previo, umbrales adaptativos y un mapa de clutter, y el factor de mejora medido en el original fue de unos 45 dB, 20 dB más que un MTI de tres pulsos con FI limitadora [L-141] y [L-146]. El MTD original se basó en el ASR-8 de la FAA (banda S de 2.7 a 2.9 GHz, $tau = 0.6 mu "s"$, ancho de haz acimutal 1.35°, 12.8 rpm, PRF media 1040 Hz, potencia media 875 W), y no usó las cuatro PRF escalonadas de ese radar [L-142].

=== Proceso de datos

La cobertura es de 47.5 nmi y el acimut se divide en celdas de $3 \/ 4$ de grado (aproximadamente media anchura de haz), con 365 000 celdas de distancia-acimut. En cada celda se transmiten 10 pulsos con PRF constante, que forman un #term("CPI")[Intervalo de procesado coherente (_coherent processing interval_): conjunto de pulsos transmitidos a PRF constante y procesados juntos.]. El CPI pasa por un cancelador de tres pulsos y un banco de ocho filtros, de modo que hay $365 000 times 8 = 2 920 000$ celdas de distancia-acimut-Doppler, cada una con su umbral adaptativo. Como el cancelador necesita tres pulsos, los dos primeros pulsos de salida (*pulsos de relleno*, _fill pulses_) se descartan, y por eso hay diez pulsos pero ocho filtros. La PRF cambia en cada CPI (cada media anchura de haz): elimina las velocidades ciegas, desenmascara blancos ocultos por clima móvil y evita los ecos de segunda vuelta que degradarían un MTI de escalonamiento pulso a pulso [L-142] y [L-143].

El banco es una FFT. Sus lóbulos laterales de $(sin x) \/ x$ (a $-13.2$ dB) se reducen restando de la salida de cada filtro la cuarta parte de la suma de los dos adyacentes: si $A$, $B$ y $C$ son las salidas sin ponderar de tres filtros contiguos, la del filtro $B$ pasa a ser $B - (A \/ 4 + C \/ 4)$ [L-143].

=== Mapa de clutter y umbrales adaptativos

Un MTI convencional elimina también aeronaves en trayectoria transversal, cuya velocidad radial es cero, aunque su sección radar es grande por mostrar el costado. El MTD las detecta con un *mapa de clutter* que guarda, para cada celda distancia-acimut, el promedio de la salida del filtro de velocidad cero en los últimos ocho barridos (32 s), actualizado en cada barrido con la suma de un octavo del valor nuevo y siete octavos del almacenado. Tarda de 10 a 20 barridos en alcanzar régimen permanente, para que los aviones no alteren el umbral, y sigue la lluvia o los cambios de propagación. Su valor multiplicado por una constante es el umbral que detecta los blancos de velocidad radial nula [L-143] y [L-144].

Los umbrales adaptativos son de tres tipos, según la posición del filtro respecto de la velocidad cero (Fig. 3.31): el filtro centrado en velocidad cero usa el mapa de clutter; los filtros 3 a 7 usan un CFAR de clutter, que promedia 16 celdas de distancia centradas en la de interés (media milla a cada lado) y multiplica por una constante; y los filtros 2 y 8, adyacentes al de cero, toman el mayor de ambos. Así se evita detectar los ecos grandes de clutter móvil. Un blanco oculto por lluvia se desenmascara porque su velocidad radial suele superar la primera velocidad ciega y se pliega a un filtro que cambia con la PRF, mientras que la lluvia (de velocidad menor) permanece en el mismo: en al menos un CPI el blanco está libre de clutter [L-144] y [L-145].

#callout(kind: "info", title: [OTRAS FUNCIONES Y GENERACIONES POSTERIORES])[
  El MTD descarta un CPI en el que algún pulso supera en 5 veces la media de los diez (eliminador de interferencia), descarta los 10 pulsos si alguno satura el A/D y agrupa los informes de un mismo blanco con un posprocesador de centroides, que descarta los de sección pequeña y baja velocidad (aves, insectos) antes del seguimiento automático [L-145].

  La segunda generación (procesador paralelo microprogramado) sustituyó la FFT por un filtro FIR y el cancelador de tres pulsos por uno de dos, con lóbulos laterales 10 dB menores y un CPI de ocho pulsos con dos periodos distintos (900 y 1100 $mu "s"$) [L-146] y [L-147]. La tercera, la del ASR-9, alterna dos CPI de periodos en razón 9/7 (de 8 y 10 pulsos, 18 en total), usa pesos de 12 bits y obtiene lóbulos Doppler de $-40$ dB frente a lluvia y rechazo de 44 dB frente a clutter de suelo (52 dB con un filtro alternativo para montaña) [L-147]. La precisión angular del ASR-9 es del orden de 0.04 anchuras de haz [L-148].
]

== Limitaciones al rendimiento MTI

=== Efecto conjunto de las limitaciones

Cuatro factores limitan el factor de mejora de un MTI: la modulación de barrido de la antena, las fluctuaciones internas del clutter, las inestabilidades del equipo y la limitación (saturación) del receptor, además de la cuantificación del A/D ya vista. Todos ensanchan el espectro del clutter, de modo que pasa más clutter y baja el factor de mejora [L-149]. Si varios efectos independientes son gaussianos, sus varianzas se suman:

$ sigma_c^2 = sigma_1^2 + sigma_2^2 + ... + sigma_N^2, $ <eq-varianzas>
// Esta expresión se encuentra en [L-149] (Ec. 3.40)

y en general (aunque los efectos no sean gaussianos) los factores de mejora de cada uno se combinan mediante

$ 1 / I = sum_i 1 / I_i, $ <eq-mejora-total>
// Esta expresión se encuentra en [L-149] (Ec. 3.41); la forma exacta procede del OCR; coincide con sumar las potencias de residuo independientes

de modo que domina el término peor [L-149].

=== Modulación de barrido de antena

Aun con un clutter inmóvil y un equipo perfecto, el espectro se ensancha porque el blanco está iluminado un tiempo finito $t_0 = n_B \/ f_p = theta_B \/ dot(theta)_s$, con $n_B$ los pulsos recibidos, $theta_B$ el ancho de haz y $dot(theta)_s$ la velocidad de barrido. El espectro es inversamente proporcional a $t_0$: más tiempo sobre el blanco, menos ensanchamiento. En muchos radares MTI este efecto fija el límite de la atenuación. Si el patrón de potencia unidireccional es gaussiano, $G(theta) = G_0 exp(-2.776 theta^2 \/ theta_B^2)$, la tensión del eco bidireccional es $s_a (t) = k exp(-2.776 t^2 \/ t_0^2)$, cuyo espectro es gaussiano con desviación típica

$ sigma_a = 1 / (3.77 t_0) = 0.265 f_p / n_B. $ <eq-sigma-a>
// Esta expresión se encuentra en [L-151] (Ec. 3.45); el patrón y la tensión del eco, en [L-150] (Ecs. 3.42 y 3.43)

Sustituir $sigma_c = sigma_a$ en la @eq-mejora-n da el límite

$ I_a = (2^n / n!) (0.6 n_B)^(2 n), $ <eq-ia>
// Esta expresión se encuentra en [L-151] (Ec. 3.46), de forma equivalente; comprobación propia: $f_p \/ (2 pi sigma_a) = n_B \/ (2 pi dot 0.265) = 0.60 n_B$

que para el cancelador simple es $0.72 n_B^2$ y para el doble $0.26 n_B^4$ (Fig. 3.32) [L-151]. En un radar de barrido por pasos, con un lote de $N_T$ pulsos, el espectro tiene un ancho del orden de $1 \/ (N_T T_p)$, pero el procesado digital con pulsos de relleno suficientes evita la limitación [L-151].

=== Fluctuaciones internas del clutter

El clutter *estacionario* (montañas, edificios, troncos gruesos, colinas desnudas) tiene un espectro muy estrecho, y el *móvil* (mar, lluvia, chaff, vegetación al viento) uno ancho [L-152]. Se usan tres modelos de espectro [L-152]:

- El gaussiano, muy usado desde la Segunda Guerra Mundial y fácil de manejar. Deja de ajustar entre 15 y 20 dB por debajo del pico, y da predicciones demasiado optimistas si la atenuación exigida es grande.
- El de ley de potencia, que ajusta mejor, pero falla entre 35 y 40 dB bajo el pico, donde resulta pesimista.
- El exponencial, que ajusta hasta unos 80 dB bajo el pico y es el mejor para vegetación al viento.

Los valores de $sigma_v$ que se citan para el modelo gaussiano (Barlow, a 1 GHz) son de 1.5 Hz (0.22 m/s) para colinas muy arboladas con viento de 20 mph, 0.11 Hz (0.02 m/s) para colinas poco arboladas en día calmado, 6.0 Hz (0.9 m/s) para eco de mar con viento, 13.4 Hz (2.0 m/s) para nubes de lluvia y 7.1 Hz (1.1 m/s) para chaff [L-153]. Nathanson ajusta, para terreno arbolado, entre 3 y 24 GHz y vientos de 1 a 25 m/s,

$ sigma_v ("media") = 0.0115 w^(1.12), quad sigma_v (90 %) = 0.021 w^(1.10), $ <eq-nathanson>
// Estas expresiones se encuentran en [L-153] (Ecs. 3.47a y 3.47b), con $w$ la velocidad del viento en m/s

y la polarización no parece influir. El modelo de ley de potencia normalizado es

$ P(f) = 1 / (1 + (f \/ f_c)^n), $ <eq-ley-potencia>
// Esta expresión se encuentra en [L-153] (Ec. 3.48)

con $f_c = k_1 exp(k_2 w)$ la frecuencia a la que la densidad espectral cae a la mitad de su valor en cero. Fishbein encontró $n = 3$ en banda X, con $k_1 = 1.33 "Hz"$, $k_2 = 0.1356 "kt"^(-1)$ y $w$ en nudos. Con $n = 3$ la densidad cae 30 dB por década, y por debajo de unos 40 dB del pico predice menos atenuación que la real [L-153] y [L-154].

El modelo exponencial (Billingsley) describe la vegetación al viento de VHF a X, hasta 60-80 dB bajo el pico. Su espectro tiene una componente continua (delta en $v = 0$) y otra alterna exponencial bilateral:

$ P_"tot" (v) = r / (r + 1) delta(v) + 1 / (r + 1) P_"ac" (v), quad P_"ac" (v) = beta / 2 exp(-beta |v|), $ <eq-exponencial-clutter>
// Estas expresiones se encuentran en [L-154] (Ecs. 3.49 y 3.50)

con $r$ el cociente entre la potencia continua y la alterna y $beta$ un parámetro de forma que apenas depende de la frecuencia (Tabla 3.1: $beta = 12, 8, 5.7$ y $4.3 ("m/s")^(-1)$ para aire ligero, brisa, viento y temporal, con $5.2$ y $3.8$ en el peor caso de los dos últimos). La razón $r$ depende del viento (en nudos) y de la frecuencia $f_0$ (en GHz):

$ r = 394 w^(-1.55) f_0^(-1.21). $ <eq-r>
// Esta expresión se encuentra en [L-155] (Ec. 3.51)

La forma de la parte alterna es invariante con la frecuencia, de modo que la velocidad Doppler del clutter es casi independiente de la frecuencia, mientras que la componente continua es mucho mayor en VHF que en X. Para este espectro, el factor de mejora del cancelador simple es

$ I_beta = (r + 1) ( (lambda f_p beta) / (4 pi) )^2 = (r + 1) (v_1 / pi)^2 (1 / (2 sigma_beta^2)), $ <eq-ibeta>
// Esta expresión se encuentra en [L-156] (Ec. 3.52), con $sigma_beta = sqrt(2) \/ beta$ (m/s) y $v_1 = lambda f_p \/ 2$

que coincide con la @eq-mejora-simple-doble si $r = 0$ y $sigma_beta$ se identifica con la desviación del gaussiano ($(lambda f_p)^2 \/ (8 pi^2 sigma_v^2)$, comprobación propia). Para $n$ canceladores,

$ I_beta (n) = (r + 1) ( (lambda f_p beta) / (2 pi) )^(2 n) (1 times 3 times 5 times ... times (2 n - 1)) / (2^n n! (2 n)!). $ <eq-ibeta-n>
// Esta expresión se encuentra en [L-158] (Ec. 3.53); para $n = 1$ se reduce a la @eq-ibeta

La Fig. 3.35 del libro compara los tres modelos normalizados a integral unidad: el gaussiano vale para velocidades Doppler bajas, el de ley de potencia para las moderadas y el exponencial para las mayores y para todo el rango [L-156].

=== Inestabilidades del sistema

Los cambios de amplitud, frecuencia o fase de stalo y coho, de las características pulso a pulso de la señal transmitida o de la temporización dejan clutter sin cancelar [L-158]. Para la amplitud, si la variación entre pulsos es una variable de varianza $sigma_(Delta V)^2$ en torno al valor medio $V_m$, la atenuación de clutter del cancelador simple es $V_m^2 \/ (2 sigma_(Delta V)^2)$ y del doble $V_m^2 \/ (6 sigma_(Delta V)^2)$, y, al incluir la ganancia media, el límite del factor de mejora es el mismo para ambos:

$ I_1 = I_2 = V_m^2 / sigma_(Delta V)^2. $ <eq-amplitud>
// Esta expresión se encuentra en [L-158] (Ecs. 3.54 y 3.55); allí la varianza se denota $sigma_v^2$, símbolo que aquí se evita para no confundirlo con la desviación en velocidad

Para la fase, un cambio $Delta phi$ entre pulsos deja un residuo $2 A sin(Delta phi \/ 2) approx A Delta phi$ en el cancelador simple, con atenuación $(1 \/ Delta phi)^2$ y factor de mejora doble. Para el cancelador doble con errores iguales ($Delta phi_1 = Delta phi_2$, como en una deriva constante de fase) es

$ I_2 = 6 / (Delta phi)^4, $ <eq-fase-doble>
// Esta expresión se encuentra en [L-158] (Ec. 3.56); el libro da también el caso de errores independientes (Ec. 3.57), no recogido aquí

y los errores de fase pesan más que los de amplitud [L-158] y [L-159].

La limitación más importante en MTI de altas prestaciones es el *ruido de fase* de stalo y coho. El espectro de un oscilador no es una delta sino que decrece al alejarse de la portadora (se mide en dBc/Hz, potencia de ruido en 1 Hz respecto de la portadora) y se nivela en el ruido térmico (Fig. 3.36a). Pasa a las señales a través de mezcladores y amplificadores de potencia y viaja en los ecos de clutter, limitando la velocidad mínima detectable. Es más fácil lograr osciladores de bajo ruido a baja frecuencia, pero multiplicar la frecuencia por $N$ eleva el ruido de fase $20 log_10 N$ dB: de 10 MHz a 10 GHz, 60 dB. Por ejemplo, un radar Doppler de 1 GHz con ancho de banda Doppler de 10 kHz, que detecte un blanco de 1 $"m"^2$ a 100 km con velocidad radial de al menos 40 m/s en clutter de $sigma_0 = 0.02$ necesita 80 dB de visibilidad bajo clutter y bandas laterales del transmisor mejores que $-120 "dB/Hz"$ a más de 200 Hz de la portadora. Se usan resonadores superconductores (osciladores de resonador dieléctrico con películas HTS llegan a menos de $-140 "dBc/Hz"$ a 1 kHz y 10 GHz), y en plataformas aerotransportadas las vibraciones degradan los osciladores de cuarzo (casi 50 dB más de ruido a 100 Hz con vibración aleatoria de 0.1 $g^2$/Hz) [L-159] y [L-160].

=== Limitación del receptor

Los ecos de clutter pueden saturar el receptor. Un limitador duro, recomendado en la literatura de la Segunda Guerra Mundial, degrada seriamente el factor de mejora, porque ensancha el espectro. Debe fijarse por encima del ruido del receptor una cantidad igual al factor de mejora buscado. Con 16.4 pulsos por barrido, si el eco puntual de clutter no supera el nivel del limitador, los factores de mejora son 22.4, 42.2 y 59.9 dB para canceladores de 2, 3 y 4 pulsos, y si lo supera en 20 dB, 20.4, 29.4 y 33.3 dB, con lo que el de cuatro pulsos casi no mejora al de tres (Shrader y Gregers-Hansen) [L-160]. Se evita con STC, celdas pequeñas, ganancia reducida cerca del horizonte, CFAR y mapas de clutter digitales, con una pérdida de sensibilidad de unos 2 dB [L-160] y [L-161].

== MTI desde una plataforma móvil

=== El problema y las dos correcciones

Cuando el radar se mueve (barco o avión), el clutter estacionario tiene Doppler distinto de cero que depende de la velocidad de la plataforma, el acimut y la elevación de cada celda, y degrada el factor de mejora. En un barco se compensa con un coho de lazo abierto si se conocen velocidad y apuntamiento, o ensanchando la muesca del filtro. En una aeronave el Doppler es demasiado grande y variable, y se usa un lazo cerrado [L-161]. Además el espectro se ensancha por el ancho de haz finito, porque los dispersores a distinta posición del haz tienen Doppler distinto [L-162]. Se aplican dos técnicas, y su combinación es el *AMTI*, MTI de plataforma móvil (la "A" significaba _airborne_ y hoy sirve para cualquier plataforma móvil):

- *TACCAR* (_time-averaged-clutter coherent airborne radar_), o MTI con enganche al clutter, que corrige el *centro* del espectro. El eco de clutter fija la frecuencia del coho con un VCO en un lazo de enganche de fase, que promedia el Doppler del clutter en un intervalo de distancia muestreado, y así la muesca del filtro lo atenúa. También compensa derivas del equipo. No elimina a la vez el clutter fijo y el móvil de una misma celda [L-162].
- *DPCA* (_displaced phase center antenna_), que corrige el *ensanchamiento* [L-162] y [L-163].

=== Ensanchamiento Doppler y DPCA

El Doppler del clutter estacionario visto desde una plataforma de velocidad $v$ es $f_c = (2 v \/ lambda) cos(theta)$, con $theta$ el ángulo entre la velocidad y la línea de visión (solo la componente de acimut). TACCAR lo compensa para el centro del haz, pero dispersores separados del centro un ángulo $Delta theta$ tienen otro Doppler, y el ensanchamiento total es

$ Delta f_c = (2 v) / lambda sin(theta) Delta theta approx (2 v) / lambda theta_B sin(theta). $ <eq-ensanchamiento>
// Esta expresión se encuentra en [L-163] (Ec. 3.58), con $theta_B$ el ancho de haz en radianes y el signo ignorado

Mirando en la dirección de la velocidad ($theta = 0$) el Doppler es máximo y el ensanchamiento nulo, y mirando de costado ($theta = 90°$) el centro está en cero pero el ancho es máximo. Para un radar UHF aerotransportado a 400 kt con un haz de 7° (Fig. 3.38), una PRF de 360 Hz ($R_"un" = 225 "nmi"$, comprobación propia: $c \/ (2 dot 360) = 416 "km" = 224.7 "nmi"$) y $theta = 90°$ hace que el espectro se pliegue [L-163] y [L-164].

La solución DPCA usa dos antenas en la dirección de la velocidad, apuntando de costado, con los centros de fase separados una distancia $v T_p$: la delantera transmite el primer pulso y la trasera el segundo, cuando ocupa el mismo punto, y el conjunto se comporta como una antena estacionaria. La alternativa más simple es una antena con un diagrama suma $Sigma$ (transmite y recibe) y uno diferencia $Delta$ (solo recibe). Al primer pulso se le aplica $Sigma_r + j K Delta_r$ y al segundo $Sigma_r - j K Delta_r$, con $K$ proporcional a $v sin(theta)$, y el cancelador resta ambos [L-164] a [L-166]. La explicación es que un dispersor a un ángulo $alpha$ del centro del haz produce entre pulsos una diferencia de fase

$ 2 eta = 2 pi delta f_c T_p = (4 pi T_p alpha) / lambda (v sin(theta)), $ <eq-eta>
// Esta expresión se encuentra en [L-166] y [L-167] (Ecs. 3.59 a 3.61), con $delta f_c approx (2 v alpha \/ lambda) sin(theta)$

y las correcciones de los dos pulsos son $plus.minus j tan(eta)$ veces el eco, aproximadas para $alpha$ pequeño por términos proporcionales a $v sin(theta)$ y al diagrama diferencia (Ecs. 3.62 a 3.70). El multiplicador $K$ es bipolar, pues cambia de signo según el lado de la plataforma [L-167] y [L-168].

=== Antenas adaptativas y STAP

Cuando hace falta más atenuación que la de DPCA se emplea la adaptatividad. Una antena adaptativa ajusta fase y amplitud en cada elemento para situar ceros hacia el ruido, la interferencia y los grandes ecos de clutter, y un MTI adaptativo elige los pesos del filtro transversal para maximizar la relación señal/clutter a partir del espectro Doppler. El *procesado espacio-temporal adaptativo* (STAP) combina ambos: en un array de $N$ elementos con $K$ pulsos por CPI, cada celda de distancia tiene $N times K$ salidas, y los pesos complejos $W_(n k)$ se eligen para maximizar la relación señal/ruido, donde "ruido" incluye clutter, interferencia y jamming:

$ V_Sigma = sum_(k) sum_(n = 1)^N W_(n k) V_(n k). $ <eq-stap>
// Esta expresión se encuentra en [L-170] (Ec. 3.72)

Con STAP se puede reducir el clutter con ceros del filtro Doppler, el de lóbulos laterales con ceros de antena (incluso el que tiene el mismo Doppler que el blanco del haz principal, que el filtrado Doppler no separa), compensar el movimiento de la plataforma y los errores del array [L-169] a [L-171]. Poner ceros en los lóbulos laterales puede distorsionar el haz principal, y parte de los grados de libertad espaciales se destina a mantener su forma. Más elementos y más pulsos dan más grados de libertad pero más cálculo, y por eso es raro un array totalmente adaptativo con muchos elementos [L-170] y [L-171].

== Radar Doppler de pulsos

=== De MTI a Doppler de pulsos

Un MTI no tiene ambigüedades en distancia, pero sí muchas Doppler (velocidades ciegas) que eliminan gran parte del espacio Doppler. A frecuencias más altas, la primera velocidad ciega baja para una PRF dada (@eq-ciegas), y en los radares aerotransportados, que necesitan frecuencias altas para un haz estrecho con antena pequeña, el movimiento de la plataforma ensancha además el clutter. La salida es aumentar la PRF, que sube la primera velocidad ciega y reduce los nulos, pero introduce ambigüedades en distancia [L-171] y [L-172]. Así hay tres tipos [L-172]:

+ *MTI* (PRF baja): sin ambigüedad en distancia, muchas Doppler.
+ *Doppler de pulsos de PRF alta*: muchas ambigüedades en distancia y ninguna Doppler.
+ *Doppler de pulsos de PRF media*: algo de cada.

Históricamente el MTI usaba magnetrón y líneas de retardo analógicas, y el Doppler de pulsos amplificador (klistrón) y bancos de filtros analógicos. Hoy ambos usan amplificador y procesado digital (un MTI puede usar un banco de filtros, como el MTD), por lo que la diferencia es la PRF y el ciclo de trabajo. Además el Doppler de pulsos recibe mucho más clutter (por el repliegue en distancia de las PRF ambiguas), y necesita un factor de mejora muy superior al de un MTI de rendimiento comparable [L-172].

=== PRF alta

Su ejemplo es el AWACS de vigilancia aérea. El espectro de un tren de pulsos es un conjunto de líneas separadas $f_p$ (Fig. 3.43). Hay un gran retorno de altitud (el suelo bajo el radar, con Doppler nulo) en $f_0$ y en $f_0 plus.minus n f_p$, que se elimina con un filtro de muesca centrado en $f_0$, igual que la fuga del transmisor. Los lóbulos laterales iluminan el suelo con ángulos de incidencia de 0 a casi 90°, y el clutter llega a $plus.minus 2 v \/ lambda$ alrededor de la portadora (con $v$ la velocidad absoluta del radar). Es grande porque muchos pulsos ambiguos en distancia iluminan el clutter a la vez (con un ciclo de trabajo del 50 % iluminan la mitad del total), así que exige un factor de mejora mayor que un AMTI, lo que no quiere decir que detecte mejor [L-172] a [L-174]. Sus mitigaciones son un banco de filtros estrechos con umbrales adaptativos y una antena de lóbulos laterales ultrabajos. El clutter del haz principal se mueve en Doppler al barrer, y se elimina con un filtro sintonizable que lo sigue. Queda una región libre de clutter, donde solo hay ruido del receptor, para blancos que se acercan de frente con gran velocidad de cierre, por lo que es la configuración ideal contra blancos rápidos a larga distancia. Los de Doppler bajo (por la cola o transversales) caen en el clutter de lóbulos laterales y solo se detectan a menor distancia [L-174] y [L-175].

La PRF de un radar X de caza o interceptor está entre 100 y 300 kHz, con ciclos de trabajo de 0.3 a 0.5. Si el banco de filtros se centra siempre en la frecuencia del clutter del haz principal, la PRF mínima es $4 v_T \/ lambda$, con $v_T$ la velocidad máxima del blanco respecto del suelo, y si está fijo en $f_0$ hace falta hasta $4 v_T \/ lambda + 2 v_p \/ lambda$ ($v_p$, velocidad de la plataforma). Hay además *pérdida por eclipsado*: el radar no recibe mientras transmite, y un eco que llega durante la emisión se pierde, con agujeros periódicos en la cobertura que se reducen con varias PRF y puertas de distancia [L-175]. Las ambigüedades en distancia se resuelven con varias PRF, habitualmente tres con razones enteras primas relativas (por ejemplo 7, 8 y 9, con un alcance no ambiguo $7 times 9 = 63$ veces el de la PRF central) y algoritmos como el teorema chino del resto, que además reducen los "fantasmas" por coincidencias falsas [L-175] y [L-176]. El resultado es un producto potencia-apertura tres veces mayor que sin redundancia, mala resolución de varios blancos cercanos y buena medida de la velocidad radial [L-176].

=== PRF media y comparación

El Doppler de pulsos de PRF media se sitúa entre la alta y el MTI, con ambigüedades en distancia y en Doppler. Sufre menos clutter de lóbulos laterales (hay menos pulsos con celdas ambiguas) y detecta mejor blancos de baja velocidad Doppler a mayor alcance, pero no tiene región libre de clutter y es peor contra blancos rápidos. Necesita 7 u 8 PRF para asegurar detección en al menos tres fuera de las zonas ciegas (Fig. 3.44), lo que exige más producto potencia-apertura que la PRF alta e incluso que el AMTI [L-176] a [L-178]. Morris estimó que la PRF alta da un 50 % más de alcance contra blancos rápidos de frente que la media con igual potencia media, y la media es superior contra blancos que se alejan a menos de 10 000 pies de altitud. Los radares X de caza intercalan modos de PRF alta, media y baja [L-177].

#figure(
  table(
    columns: 3,
    table.header[Tipo de radar][PRF (valor ilustrativo)][Ciclo de trabajo],
    [Doppler de pulsos de PRF alta (banda X)], [100 a 300 kHz], [hasta 0.5],
    [Doppler de pulsos de PRF media (banda X)], [10 a 30 kHz], [0.05],
    [PRF baja (banda X, sin Doppler)], [1 a 3 kHz], [0.005],
    [AMTI de PRF baja (UHF)], [300 Hz], [bajo],
  ),
  caption: [Valores ilustrativos de PRF y ciclo de trabajo (Tabla 3.2 de [L-179]). Para otras bandas, la PRF es proporcional a la frecuencia RF.],
) <tab-prf>
// Esta tabla se encuentra en [L-179]

El AMTI de PRF baja, en cambio, no tiene ambigüedades en distancia y sufre muchas Doppler, necesita TACCAR y DPCA y funciona mejor en UHF o banda L. Está libre de clutter a larga distancia por la curvatura de la Tierra, requiere menos producto potencia-apertura, no usa PRF redundantes y es más simple y barato, pero no sirve en los radares X de caza que miran hacia abajo [L-179] y [L-180]. El E-2C Hawkeye (UHF, AMTI) y el E-3 AWACS (banda S, Doppler de PRF alta) tienen rendimiento comparable [L-177] y [L-180]. En el caso de un radar naval de banda C con PRF de 4 kHz y antena a 45 rpm, el alcance no ambiguo es $c \/ (2 dot 4000) = 37.5 "km"$ y la velocidad no ambigua $lambda f_p \/ 2 = 110 "m/s"$ con $lambda = 5.5 "cm"$ (comprobaciones propias) [L-182].

== Otros temas Doppler

=== MTI no coherente, de área y adaptativo

En el MTI *no coherente* (o "externamente coherente") el eco de clutter hace de referencia (Fig. 3.46). Es simple, pero necesita clutter presente en la celda junto al blanco (si no, el cancelador cancela el blanco, y se conmuta dentro y fuera) y tiene mucha peor mejora que el coherente, pues no hay canal $Q$ y la referencia es más ruidosa [L-183]. El MTI de *área* resta la amplitud de cada celda de distancia-acimut de un barrido a la del siguiente, sin usar el Doppler: no necesita radar coherente ni sufre velocidades ciegas, pero exige que el clutter permanezca estacionario entre barridos. Una variante resta pulsos muy cortos (nanosegundos) pulso a pulso, y es atractiva en banda ultraancha, donde el Doppler no es constante a lo largo del espectro. El MTI *adaptativo* elige los pesos del cancelador según el clutter observado (un cancelador de cuatro pulsos pone sus tres ceros en el Doppler del clutter), y es poco usado por el éxito del MTD [L-189] y [L-190].

=== Detección de móviles desde el aire

Desde una aeronave se detectan blancos móviles de superficie con cuatro métodos: GMTI (un AMTI con PRF baja o media sin ambigüedades), SLAR con MTI no coherente, SAR con filtrado Doppler e InSAR [L-184]. El InSAR, o SAR interferométrico, usa dos antenas laterales separadas a lo largo de la trayectoria y compara la fase de cada píxel en dos imágenes ligeramente desfasadas en el tiempo, de modo que un blanco móvil cambia de fase y uno estacionario no. El Joint STARS (E-8C, banda X) usa una antena de 24 pies con 456 por 28 elementos y tres aperturas independientes de 8 pies, y combina la suma de aperturas adyacentes para anular el clutter de igual distancia y Doppler que el blanco. Con un haz de 2° en el través y 240 m/s, el espectro de clutter es de unos $plus.minus 4 "m/s"$ ($240 sin(1°) = 4.2 "m/s"$, comprobación propia), y con precisión angular de 0.1 anchuras de haz se llega a $plus.minus 0.4 "m/s"$ [L-184] a [L-187].

=== Agilidad en frecuencia, otras formas de onda y el radar CW

El MTI introduce una pérdida de integración de ruido de unos 1.0, 1.8 y 2.2 dB para el cancelador simple, doble y triple, normalmente poco importante porque se usa donde manda el clutter [L-187]. La agilidad en frecuencia pulso a pulso mejora la detectabilidad al decorrelar los ecos (Swerling 1 pasa a 2) y obliga al jammer a repartir su potencia, pero es incompatible con el procesado Doppler: un cambio de frecuencia $Delta f$ modifica la fase del eco de un blanco puntual estacionario en $4 pi Delta f R \/ c$ y deja clutter sin cancelar. El compromiso es transmitir varias frecuencias en secuencia y repetir las mismas para el MTI [L-191]. Las propuestas de MTI de dos frecuencias y de radar delta-$k$ (procesado no lineal con 9.3 y 9.4 GHz para simular 100 MHz, con velocidades ciegas 93 veces mayores) no funcionan: la mezcla anula la ventaja y genera espurias [L-192] y [L-193].

En la detección con un *solo pulso* hace falta al menos un ciclo Doppler dentro del pulso, $tau > T_d = 1 \/ f_d = lambda \/ (2 v_r)$, de modo que la velocidad mínima detectable es

$ v_"min" = lambda / (2 tau). $ <eq-vmin>
// Esta expresión se encuentra en [L-188]

Con $tau = 2 "ms"$ y $lambda = 70 "cm"$ resultan 175 m/s (unos 350 kt) y a 94 GHz una velocidad mínima de 100 kt exige $tau = 32 mu "s"$ (comprobaciones propias: $0.7 \/ (2 dot 0.002) = 175$ y $3.19 dot 10^(-3) \/ (2 dot 51.4) = 31 mu "s"$). No tiene velocidades ciegas, pero requiere pulsos largos o longitudes de onda cortas [L-188]. El radar de *ráfaga de pulsos* repite una ráfaga de 8 a 32 pulsos con PRF alta o media a una PRF baja suficiente para no ser ambigua en distancia [L-188].

Las dos ediciones anteriores del libro dedicaban un capítulo al *radar CW*. Aquí se omite, porque el Doppler de pulsos lo reemplazó en la detección en clutter, pero sigue siendo útil en radares de velocidad, espoletas de proximidad, navegadores Doppler y guiado de misiles semiactivos. Para largo alcance el CW simple tiene seis limitaciones: falta de aislamiento transmisor-receptor, ruido de parpadeo del receptor homodino, ausencia de filtro adaptado, ambigüedad entre acercarse y alejarse, más clutter que los radares de pulsos y ausencia de medida de distancia [L-193] y [L-194].

#callout(kind: "info", title: [QUÉ QUEDA PARA LOS SIGUIENTES CAPÍTULOS])[
  El clutter como límite de la detección se trata en el capítulo 7, la integración de pulsos con CFAR en el capítulo 5 y el seguimiento en el capítulo 4. Las referencias y los problemas del capítulo 3 no se resumen aquí.
]
