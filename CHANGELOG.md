# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- **Lo que fusiona Dependabot también se publica** (`blog.RQ016`).
  `pages.yml` corre además cada día a las 04:23 UTC y publica solo si `main`
  tiene algo que el último despliegue no tiene, o si ese despliegue falló.
  Sin esto, lo que fusiona el auto-merge de `blog.RQ015` se quedaba sin
  publicar hasta el siguiente cambio a mano.

- **Las subidas menores de Dependabot se fusionan solas** (`blog.RQ015`).
  Hasta ahora cada PR de Dependabot esperaba a que alguien le diera al botón,
  aunque fuera un cambio de 5.0.0 a 5.0.1 con todo en verde. Ahora, si la
  subida es patch o minor, un workflow activa el auto-merge y GitHub la
  fusiona en cuanto pasan los 4 gates. Las major se quedan abiertas para
  revisarlas a mano.

- **Cada día comparte con su propia foto** (`blog.RQ012`). Hasta ahora las 26
  entradas compartían la misma tarjeta, la del kilómetro 0: daba igual que
  mandaras el día 11 o el día 20, la previsualización era idéntica. Ahora cada
  una de las **24 entradas de día** declara la suya, hecha de **su primera
  foto**.

  Y no es la foto a pelo, que era la trampa: el 88% de las fotos del viaje son
  verticales de móvil y las aplicaciones recortan la tarjeta a 1,91:1, así que
  servirlas tal cual dejaría a la vista una banda del centro — un torso, media
  bici, el suelo. `_tools/preparar-tarjeta.sh` mete la foto entera escalada a
  la altura de la tarjeta y rellena los lados con la misma foto ampliada y
  desenfocada, que es lo que se hace en los vídeos verticales. Las 24 salen a
  1200 × 630 y ocupan 2 MB en total.

  Las dos entradas por temas no llevan foto, así que se quedan con la tarjeta
  del sitio. El test de `blog.RQ012` comprueba las tres cosas que pueden
  romperse sin que se note: que cada día declare su tarjeta, que la tarjeta
  exista y mida lo que debe, y que no haya tarjetas que no use nadie.

- **El contador ya cuenta.** `analitica.goatcounter` pasa a
  `pedaleando-por-corea`, el sitio dado de alta en GoatCounter, y con eso el
  include de `blog.RQ013` deja de estar en blanco: cada página publicada suma
  una visita, sin cookies y sin pedir consentimiento. Panel en
  `pedaleando-por-corea.goatcounter.com`. Vaciar la clave vuelve a apagarlo
  sin tocar nada más.

- **Tres piezas para que el blog se encuentre y se sepa si se lee**
  (`blog.RQ012`, `blog.RQ013`, `blog.RQ014`). El punto de partida, medido y no
  supuesto: una búsqueda `site:donjorgito.github.io` en Google devuelve
  **«no obtuvo ningún resultado»**, y en Bing tampoco hay nada. O sea que el
  sitio estaba bien hecho para ser indexado —sitemap, `jekyll-seo-tag`,
  `description` en todas las entradas, sin `noindex`— pero **Google no lo
  había descubierto**: nadie le había dicho que existe y no hay enlaces
  entrantes que lo lleven hasta aquí.

  - **Tarjeta de previsualización al compartir un enlace.** Antes, al pegar
    la dirección en WhatsApp o en un mensaje de Instagram, salía una línea de
    texto sin foto. Ahora sale la imagen de los tres con la bandera en el
    kilómetro 0, recortada a 1200 × 630 desde la foto **ya publicada** (sin
    EXIF, sin coordenadas) en `assets/img/tarjeta-social.jpg`. Va declarada en
    `defaults`, no como clave del sitio, porque `jekyll-seo-tag` 2.8 solo lee
    `page.image`: una `image:` global no habría pintado nada. Cada entrada
    puede poner la suya y gana sobre esta.
  - **La propiedad en Search Console, acreditada.** `_config.yml` declara
    `google_site_verification`, que `jekyll-seo-tag` convierte en la etiqueta
    `meta` de todas las páginas. Es lo que permite mandarle el sitemap a
    Google y leer después las búsquedas por las que entra la gente.
  - **Contador de visitas, apagado hasta que se le ponga el código.**
    GitHub Pages no registra accesos, así que sin esto no hay forma de saber
    si lo leen. `_includes/analitica.html` carga GoatCounter —sin cookies,
    sin identificadores, sin aviso de consentimiento— y solo si se cumplen
    dos condiciones: compilación de producción y `analitica.goatcounter` con
    un código. El script va pineado a `count.v5.js` con su hash `integrity`,
    comprobado contra el fichero que sirve GoatCounter hoy. De paso
    desaparece el `google-analytics.html` del tema, que era lo que había
    enganchado al `<head>` y que habría metido cookies.
  - **Las historias de Instagram, enlazadas.** La portada enlaza el álbum de
    historias destacadas del viaje («Corea a piñón!») y avisa de que
    Instagram pide tener cuenta para abrirlo, con el perfil como alternativa;
    y `instagram_username` pone el icono del perfil en el pie de todas las
    páginas. Enlazado y no incrustado: un `iframe` de Instagram metería sus
    cookies y sus scripts en todo el sitio, que es justo lo que evita el
    contador elegido.

  El test de fotos (`blog.RQ010`) daba por huérfana la tarjeta social, porque
  solo buscaba las imágenes usadas desde las entradas. Ahora también cuenta
  como usada la que declara la configuración del sitio.

- **Contador de kilómetros en todas las entradas del viaje**, arriba y abajo
  de cada día, con **dos cuentas en paralelo**: los kilómetros **pedaleados
  de verdad** y el **avance sobre los 633 del 국토종주**, cada uno con su
  acumulado. Salen **784 km pedaleados para 633 de ruta**: ciento cincuenta
  de propina en desvíos.

  *La cuenta de la ruta es exacta.* Las posiciones de las cabinas están
  ancladas en tres datos comprobados: el canal Ara son **21 km**,
  **상주상풍교 es el km 309** (del mapa oficial que fotografiamos el día 12)
  y **낙동강하구둑 el 633**. Cierra sola: del 상풍교 al 구미보 salen **47
  km**, exactamente los «47 km de sello a sello» que ya contaba el día 12, y
  los días suman 633 clavados.

  *La cuenta del total es aproximada.* A los km de ruta se le suman las idas
  y venidas a los alojamientos, medidas una a una sobre el track de fotos de
  cada jornada, más los desvíos gordos que ya cuenta el texto: los **34 km de
  Mapo al kilómetro 0**, los **20 de la perdida antes de Ipo** y los **26 de
  volver solo a Gumi a por el libro electrónico**.

  *Y la bici se aparca al llegar al alojamiento*, que es lo que se hizo todos
  los días: nada de lo que pasa después cuenta. Ni las cenas, ni el **Uber de
  ida y vuelta a Dodongseowon** del día 15, ni **Haeundae** el día 18, que
  fue en metro y con las bicis ya entregadas.

- **El robot que patrulla Deoksugung** (día 5), con foto. Es el **순라봇**
  (**궁능순찰로봇**), el robot de patrulla con IA del **궁능유적본부**:
  conduce solo con lídar y visión artificial, lleva cámara normal y térmica
  y busca incendios, intrusos o visitantes caídos, conectado a una sala de
  control. El nombre es un chiste: **순라** era la ronda nocturna del Joseon
  y los que la hacían, los **순라군**. Lo probaron en Deoksugung de agosto a
  noviembre, después de un primer ensayo en **Changdeokgung** —el palacio del
  día anterior— entre febrero y abril; en las tumbas de **서오릉**, con
  cuestas, pusieron en cambio **un robot de dos piernas**.

- **El juego del calamar en el patio del 우화관** (día 6). Las líneas de la
  tierra no eran las trazas de los cimientos antiguos: es el campo del
  **오징어**, con el círculo arriba y el cuerpo recto debajo, que es de donde
  le viene el nombre a la serie. El patio funciona como **zona permanente de
  juegos tradicionales** de la fundación cultural de Suwon —오징어,
  **사방치기** y **딱지치기**—, gratis y sin reserva de nueve a cinco y media.

- **Quién eligió el asador de pollo de Suwon** (día 6), con sección propia:
  al salir del palacio entramos en la **oficina de turismo** de al lado a
  preguntar por la zona, y el señor que atendía era **muy mayor y hablaba
  español**. Le pedimos recomendación para el pollo frito y nos escribió a
  mano los dos nombres en un papelito. Bajamos la calle comparando sus
  garabatos con los carteles de cada puerta hasta dar con el primero. El pie
  de foto antes no contaba de dónde salía el papel.

- **El bicho azul del 강천섬 tiene nombre** (día 10). Es un **tigre**, el
  animal nacional coreano, y no un tigre cualquiera: la cara ancha, los ojos
  saltones y los colmillos de dibujo animado vienen de la pintura popular del
  Joseon, el género **작호도 (鵲虎圖)** o **까치호랑이**, «la urraca y el
  tigre» — el tigre pintado ridículo como sátira del *yangban* y la urraca
  plantada con dignidad como el pueblo llano. De ahí salió **호돌이
  (Hodori)**, la mascota de los **Juegos Olímpicos de Seúl de 1988**. Se
  añade además que 강천섬 funciona como museo al aire libre dentro del
  programa **«지붕 없는 박물관»** de la fundación cultural de Gyeonggi. El
  cartelito de la obra sigue siendo ilegible incluso ampliado, así que la
  escultura se queda sin título y sin autor.

- **La comida de mediodía del día 4** (`blog.RQ010`): la mesa del menú único
  a las **12:18** en una callejuela de Insadong, con las dos cazuelas de
  piedra, el arroz, las sopas y la fila entera de banchan. Hasta ahora el
  menú único se contaba sin enseñarlo.

- **El récord de la fuente del puente de Banpo** (día 4). El día decía «una
  cortina de agua de más de un kilómetro» sin más: son **1.140 metros**, y
  desde **2008** está en el **Guinness como la fuente de puente más larga
  del mundo**.

- **El día 24 pasa de cuatro fotos a ocho** (`blog.RQ010`), con una sección
  nueva —**«La noche en el aire»**— que hasta ahora no existía: el día
  empezaba directamente en Barajas. Y con un dato que no estaba en ninguna
  parte: **la vuelta fue con Cathay Pacific**, y se sabe porque el winglet
  de la foto lleva el pájaro blanco sobre verde de la compañía. Entran el
  **autorretrato de los tres acomodados para el tramo largo**, **Hong Kong
  de noche desde la ventanilla**, la **bandeja de a bordo** y **el ala al
  amanecer**. Al pasajero de la fila de atrás se le difumina la cara.

  Y el **día 23** se lleva una más: el **dónut** de la espera en el
  ventanal, con la pista delante.

- **El día 23 pasa de cuatro fotos a diez** (`blog.RQ010`). Lo mejor es lo
  que estaba escondido en las de las 08:40: no eran de la calle, eran del
  **desayuno dentro del alojamiento** —las coordenadas coinciden con las de
  la casa—, y fue **el desayuno menos coreano de los veinticuatro días**:
  huevos fritos, pan de molde, mantequilla en porciones y café con leche en
  vaso. Entran también el **tren al aeropuerto**, el **carro de maletas en
  el vestíbulo de Incheon** (11:59), la **cola** de las 12:34, el **plano
  general de la corte de Joseon** bajo la pantalla gigante de Lancôme y la
  **«water zone» de la escala en Hong Kong**.

  Privacidad: en la foto del tren va difuminada **la cara de la pasajera
  dormida** del asiento de al lado, y en la del desayuno, **el escudo
  municipal de la camiseta**.

- **El día 22 pasa de tres fotos a doce** (`blog.RQ010`), y con dos sitios
  que el texto no sabía nombrar. Los **mandus callejeros** no eran de un
  puesto cualquiera: la caja de la foto pone **남대문 가메골 손만두 ·
  "since 1978"**, y las coordenadas caen en **남대문시장4길**, el mercado
  de Namdaemun — un clásico de cola, **왕만두** de masa gruesa a **1.200
  wones la pieza**, que cuadra con los 12.000 del apunte. Y la plazoleta del
  busking de media tarde es el arranque del **재미로**, la **calle del tebeo
  de Seúl**: 450 m desde la boca 3 del metro de Myeongdong hasta el Centro
  de Animación, convertidos en calle temática en **diciembre de 2013** con
  obra cedida gratis por unos **setenta autores coreanos**, el centro
  **재미랑** a media subida y la escultura de **SEOUL** a la entrada.

  Entran el **KTX en el andén de Busan** (06:46) y el **interior del vagón**
  (07:01), la **pantalla del traductor** con las indicaciones que escribió
  la dueña del alojamiento, el **retrato de las 13:39** al salir de la
  clínica, el **busking del 재미로**, la **caja de mandus**, el **tablón de
  precios del asador**, **Myeongdong de noche** y una balda de la
  **cosmética** comprada.

- **El día 17 pasa de cuatro fotos a nueve** (`blog.RQ010`). El alto de media
  tarde en Mulgeum no era un parque cualquiera: arriba de la escalinata está
  el **양산항일독립운동기념탑**, el monumento de Yangsan a la resistencia
  contra la ocupación y a la independencia, levantado en **2009** en el
  parque vecinal nº 7 de 가촌리 por **550 millones de wones** —400 del
  ayuntamiento y 150 del Ministerio de Patronazgo a los Patriotas y
  Veteranos—, con los **cuatro trigramas del 태극** en la base de los
  pilares, tres episodios en bajorrelieve (**의병**, Gobierno Provisional y
  **광복군**) en los muros curvos y un **위패벽** con las tablillas de los
  nombres. Entran la **escalinata**, la **base con los relieves** y el
  **autorretrato de las 16:05**.

  Se añaden también el **gesto de sellar dentro de la caseta** de
  양산물문화관 (14:14, dos minutos antes de la foto que ya estaba) y la
  **까치 de las 16:18**, la urraca coreana (*Pica serica*), especie propia
  desde **2018** y **길조** de manual: «si la urraca canta por la mañana, es
  que viene visita».

- **Seis fotos que faltaban en los días 9, 11 y 16** (`blog.RQ010`), todas
  pedidas una por una: el **autorretrato en la presa de Ipo** (día 9, 16:25,
  con las mismas coordenadas que la foto del río que ya estaba); el **puesto
  de manzanas de Mungyeong con dos de los viajeros** y el final del **갈비탕
  apurado a dos manos** (día 11); y las **cabinas del día 16** que el texto
  citaba sin enseñar: **창녕함안보 por fuera y por dentro** y la del **구름재
  인증센터**.

  Del puesto de manzanas sale además un dato que no estaba: la palabra que se
  repite en los carteles rojos es **감홍**, que no es la marca sino **la
  variedad** —piel roja oscura, muy dulce, solo en su punto en octubre y
  especialidad de la comarca, apodada «el Hermès de las manzanas»—, y la
  carpa blanca del fondo es del **ayuntamiento de Mungyeong**.

  Privacidad: en esa foto van difuminados **el teléfono móvil del vendedor**,
  que estaba repetido en dos pancartas, y **la cara de la vendedora**.

- **El día 15 pasa de cinco fotos a diecinueve** (`blog.RQ010`). De los 83
  archivos del día salen catorce más: la **cabina de 달성보** (12:14, el día
  la citaba sin enseñarla), el cartel del **낙동강**, el túnel del carril
  bici, el **muro de teja y barro**, las **placas 道東書院 / 中正堂**, la de
  **居仁齋**, el **ginkgo de Kim Goeng-pil**, las piezas de luz **de día** y
  **de noche**, el **ginkgo iluminado**, un **huevo de cerca**, la **pantalla
  de autocheck-in del motel**, la **pantalla del pedido** del asador, la
  carne en la parrilla y la **mascarilla facial** de las 21:38.

  Del texto, todo nuevo y con fuente: Dodongseowon se fundó en **1568** como
  **쌍계서원**, ardió en la invasión japonesa, se reconstruyó en el sitio
  actual en **1604-1605** y en **1607** el rey le dio cédula y el nombre
  actual —«la vía vino al este»—, rebautizando de paso el pueblo. Fue una de
  las **47 seowon** que se libraron de la orden de supresión de **1871**. Y
  el hallazgo: desde **1963** el aula 중정당, el santuario y **la tapia** son
  **보물 제350호**, y esa tapia —zócalo de piedra, cinco hiladas de 암키와 y
  discos de 수막새 cada metro, por la armonía del 음양— es **el único muro de
  barro de Corea declarado Tesoro**. Las dos residencias se llaman **거인재**
  y **거의재**, «habitar en el 仁» y «habitar en el 義», y el 거인재 cuenta
  como pabellón *del este* aunque esté al oeste, porque queda a la izquierda
  del que preside. El ginkgo es el **김굉필나무**: más de 400 años, unos 25 m
  y 8,8 m de perímetro.

  Y dos cosas que solo se ven en las fotos: el **kiosco de autocheck-in** del
  motel, con el catálogo entero (트윈 80.000, 특실 y 온돌 60.000, VIP 70.000,
  장애인실 60.000) y los 사용중 de las ocupadas; y la letra pequeña de la
  pantalla del asador — **3.000 wones de 상차림 por mesa**, primer pedido
  desde 500 g y el banchan extra del **셀프코너**. El hotel, además, está
  dentro del **대구국가산업단지** y se cenó en **과학마을**.

  Método (`blog.RQ002`): EXIF/GPS de los 83 archivos cruzado con Nominatim
  (달성보 en 논공읍, el 서원 en 구지서로/현풍읍, el hotel en
  국가산단대로42길/대구국가산업단지); fuentes de texto, ko.wikipedia
  (달성 도동서원 y 달성 도동서원 중정당·사당·담장, que es de donde salen el
  보물 350 y el detalle del muro) y búsqueda abierta para el ginkgo y los
  nombres de las residencias.

- **El día 19 pasa de cinco fotos a trece** (`blog.RQ010`). Entran
  **dia-19-el-templo-y-la-gente** (11:34, la terraza del templo con todo el
  mundo dentro), los tres dragones de 용궁사 —**dia-19-el-dragon-pintado**
  (madera y 단청), **dia-19-la-esfera-sobre-los-dragones** (granito con la
  sílaba 옴) y **dia-19-el-dragon-de-hierro** (el de metal sobre los
  pinos)—, **dia-19-el-puerto-bajo-el-puente** (el puerto pesquero con el
  puente de Gwangan y Marine City detrás), **dia-19-where-are-you-from** (el
  panel de pegatinas por país), **dia-19-look-forward** (la escultura de
  bronce de 광복로, 18:46) y **dia-19-maquinas-de-peluches**.

  Del texto: el nombre **海東龍宮寺** desglosado; los **108 escalones** y el
  **득남불**, el Buda de barriga negra de frotarla; el **해수관음대불** de
  unos diez metros y la condición de **관음성지**. Y la parte incómoda: el
  templo dice haberse fundado en **1376** por 나옹화상 혜근, pero en **1999**
  《부산일보》 contó que el **기장군청** publicó esa versión en su boletín y
  **tuvo que rectificarla como dato no confirmado** cuando el **기장문화원** y
  vecinos objetaron; el director del centro cultural cifró entonces la
  antigüedad real en **veinte o veinticinco años** y un vecino declaró que el
  terreno se usaba para cultivo y pastoreo. En **2021** el templo seguía
  tramitando su registro como **말사** de **화엄사** (distrito 19 de la orden
  Jogye). De la noche: **광복로** viene de **光復** (la Liberación de 1945),
  está en 광복동 y se reconvirtió de carretera de dos carriles en calle de
  sentido único con aceras ensanchadas.

  Método (`blog.RQ002`): horas y ubicaciones del templo, Gwangalli y 광복로
  verificadas con el EXIF y el GPS de los archivos y cruzadas con Nominatim
  (la foto de las 18:46 cae en 광복로, 남포동3가, 중구); fuentes de texto,
  ko.wikipedia (해동용궁사) con sus dos referencias —《부산일보》 y 불교닷컴— y
  búsqueda abierta para el 득남불 y el 해수관음대불. Lo que **no** se ha
  podido verificar se dice en el propio texto: la autoría de la escultura
  «Look Forward» y la ubicación de las dos fotos llegadas por WhatsApp (el
  panel de pegatinas y el salón de máquinas), que no llevan EXIF.

  Privacidad (`blog.RQ005`): dos recortes hechos a propósito para dejar fuera
  a desconocidos reconocibles —la persona del fondo en la foto de la esfera y
  el pescador del borde inferior en la del puerto—.

- **El día 21 gana una foto y el contexto de 서면** (`blog.RQ010`). El día
  solo tiene **nueve archivos** en total, y de esos nueve **dos son carteles
  con la contraseña del wifi** (una cafetería y el hotel) y otro es el montaje
  que el autor pidió no publicar, así que el margen era corto: entra
  **dia-21-bujeon-a-reventar**, el pasillo del mercado a reventar de gente.

  Del texto: **서면** no es «un barrio comercial» sino uno de los dos centros
  urbanos de Busan y el cruce de las líneas 1 y 2 del metro, con la
  **서면 메디컬 스트리트** —una avenida de clínicas, muchas de cirugía
  estética, a la que vienen a operarse de Japón y China— a dos pasos de la
  Olive Young. Y el mercado de Bujeon no está solo: son **seis mercados
  seguidos** entre el cruce de Seomyeon y 부전역, asociados desde **2006**
  como **부전마켓타운**, levantados por los desplazados de la Guerra de Corea
  y alimentados por lo que llegaba en tren a 부전역 — la misma historia que la
  de Gamcheon el día anterior. La «peramanzana» queda identificada: es el
  **배** (*Pyrus pyrifolia* var. *culta*), la pera coreana, que madura en
  octubre.

  Privacidad (`blog.RQ005`): en la foto del mercado se mosaicaron **las dos
  caras reconocibles** del primer plano, una vendedora y un cliente. Los
  carteles del wifi no se publican, obviamente.

- **Cuarta tanda de fotos** (`blog.RQ010`), **55 más**, para engordar los días
  que se habían quedado con dos o tres: el día 6 (Suwon y la Torre N) sube de
  3 a 14, el día 8 (de Seúl al kilómetro 0) de 3 a 12, el día 9 (del Han a
  Yeoju) de 4 a 15, el día 10 (Yeoju →
  Chungju) de 2
  a 10, el día 11 (el puerto de Ihwaryeong) de 3 a 10 y el día 12 (Sangju y el
  principio del Nakdong) de 3 a 11. Entran el paso por
  encima de la presa de 강천보, el **gato azul de 강천섬** —la escultura que se
  queda sin nombre porque el cartel no se lee—, el camino de 탄금대, el cruce
  de moteles de 용교리 con su castillo de neón, la carta del bunsik y la cena
  al otro lado del río; y del día 11, el cartel de **«←정상 5km»**, el valle
  desde lo alto del puerto, el **문경문** con sus tablillas en hanja, el
  **baño de pies** —que era el «hallazgo del viaje» y no tenía foto—, el
  puente de «piel de jirafa» y la carta y la mesa del 명문가마솥식당.

  Privacidad de esta tanda (`blog.RQ005`): en la cena del día 10 había **una
  cuenta bancaria y dos teléfonos** legibles en los rótulos de la ventana
  —difuminados y mosaicados, porque con `-blur` solo se seguía leyendo
  «269-4»—; en la del día 11, **el teléfono de la puerta**; y en el baño de
  pies se difuminaron **las dos caras** del fondo que se reconocían a tamaño
  de publicación. El calendario de pared del comedor se dejó: a 844 px de
  ancho los números miden tres píxeles y no hay ningún día marcado
  (`blog.RQ008`).

  Y de medir el GPS de cada foto salieron datos y **una corrección**. El día
  10 va **de 69 a 107 metros** en toda la etapa, que es la prueba de que lo de
  «ninguna cuesta» no era una impresión. En el día 11, en cambio,
  **Ihwaryeong son 548 metros, no 539**: lo dicen el monolito del propio
  collado («백두대간 이화령 해발고 548m») y todas las fuentes consultadas, así
  que se ha corregido en las ocho veces que aparecía. Se añade también el
  perfil medido parada por parada —104 m al salir de Chungju, 223 en Suanbo,
  **264 en el cruce de Haengchon**, 557,8 arriba, 118,8 al final de la
  tarde—, que demuestra que **entre los dos puertos se baja**, y el hecho de
  que la cima es **la divisoria entre la cuenca del Han y la del Nakdong**: el
  cambio de río del viaje entero ocurre ahí.

  Del arco del **영남대로** salieron dos cosas que el texto no contaba: que la
  lista de etapas del camino real de Joseon (Chungju, Yeonpung, Mungyeong,
  Hamchang, Sangju, Daegu, Cheongdo, Miryang, Yangsan, Dongnae) **es la ruta
  que hicimos**, y que el carril se llama 새재 자전거길 por un paso, el
  문경새재, **por el que no pasa**: cruza por Ihwaryeong, cuatro kilómetros al
  suroeste.

  Del día 12 entran ocho: el **pasaporte abierto en la página del Nakdonggang**
  delante de la cabina del 상주상풍교, el museo de la bicicleta de Sangju por
  fuera y su **biciclo** por dentro, el **túnel de luz de 원평동** al
  anochecer, y la cena entera —la mesa con la parrilla y los platillos, la
  tabla de hanwoo, **la pantalla del traductor del cocinero** y la foto con
  él—. La página del pasaporte es la que más ha dado: de ahí salen las
  **distancias entre cabinas** impresas en el mapa (11 km al 상주보, 17 al
  낙단보, 19 al 구미보, 35 al de Chilgok → 47 km de sello a sello ese día) y la
  letra pequeña del pie, que dice que el tramo del Nakdong del 국토종주, de
  상주상풍교 a 낙동강하구둑, mide **324 km** — o sea que al sellar el 상풍교
  quedaban 324 de los 633 y aún no se había llegado a la mitad.

  Dos **correcciones** del día 12 contra la evidencia. El sello del 상풍교 pasa
  de **10:26 a 10:12**, que es la hora de la foto en la que el sello **ya está
  puesto** en el pasaporte (las 10:26 eran las fotos de grupo, un cuarto de
  hora después). Y se cae lo de que «en el patio de fuera hasta prestan bicis
  raras para dar una vuelta»: lo que hay es una **fila de bicis antiguas
  apoyadas en la barandilla de la terraza** y, dentro, un biciclo **atornillado
  a una peana** para subirse a hacerse la foto. Se describe lo que se ve.

  Hallazgos de leer los rótulos con lupa: el cartel oficial de la cabina dice
  **«SANGJUSANGPUNG BRIDEG»**, con la G y la E cambiadas; la pancarta del museo
  anuncia el **주말 문화학교** en el salón multiusos del 2.º piso, **el 2.º y el
  4.º domingo de cada mes de 13:00 a 16:00**; y las cámaras del asador son
  **음이온 해동숙성고** de marca **Everest**, cámaras de descongelado y
  maduración por iones negativos.

  Privacidad y criterio del día 12 (`blog.RQ005`): la pantalla del traductor se
  publica **entera** porque no hay en ella ningún dato personal —solo
  «스페인어» y el botón «새 번역»— y porque es la prueba de que la cita larga del
  post está transcrita palabra por palabra. La foto **con el cocinero** se
  publica **sin difuminar y sin nombre**: posó él, abrazado a los dos, y no hay
  ningún dato identificativo a la vista. El placard de precios de la mesa se
  comprobó al 300 %: no se lee nada. Y el túnel de luz **se queda sin nombre a
  propósito**: no hay cartel en la foto y no se ha podido verificar que tenga
  uno, así que se dice eso.

  Del día 8 (el kilómetro 0) entran nueve, y de paso el post gana la mitad de
  los datos que le faltaban: la **bandera de Pilar de la Horadada** desplegada
  delante del centro de certificación, el **cartel de la oficina** —que no dice
  국토종주 sino **4대강 자전거길 인증센터**, la red de los cuatro grandes ríos—,
  la losa de **«0 m · START»**, el **arco de salida con sus dos chapas (서울 21
  km / 부산 633 km)**, el túnel vegetal del canal Ara, el **pasaporte con los
  tres sellos del día** y la cena del 정다운식당 (la carta de la pared, la mesa
  con el tubo de cobre y la parrilla en marcha). La ficha del pasaporte da el
  tiempo oficial del tramo, **21 km en 1 h 30 min**, y los sellos dan el real:
  de 13:49 a 16:02, **2 h 13** con parada en el CU. Se añade también la tabla
  de precios de la carta tal como estaba esa noche y el dato de que los
  **정식** del mediodía van a 11.000 y 12.000 wones, que es lo que respalda el
  «sitio de barrio para oficinistas» que ya decía el texto.

  Y del día 6 entran once, que es el día que peor parado estaba: tres fotos
  para una fortaleza Patrimonio de la Humanidad, un palacio, nueve mercados y
  una torre. Ahora están el **LOVE del parque de 장안**, la **puerta norte** de
  Hwaseong desde los escalones y su placa en hanja —**長安門**, legible en la
  foto—, el **수원천** corriendo por dentro de la muralla, las figuras
  recortadas y el **patio del 우화관** en el palacio, el logo de **«JINMI
  CHICKEN SINCE 1981»** en el cristal de la pollería, **las dos bandejas** de
  pollo en la mesa, una galería del mercado cubierto, Seúl de noche desde
  Namsan y los **candados** del mirador.

  Con ellas el post gana cuatro secciones y los datos que las sostienen, todos
  verificados: la muralla mide **5,74 km** y se hizo entre **1794 y 1796** con
  el diseño de **Jeong Yak-yong**, que se inventó una grúa y un carro para
  abaratarla y lo anotó todo en el **화성성역의궤**, el informe de obra que
  permitió reconstruirla igual después de la guerra de Corea; **장안문** es la
  puerta norte pero también la principal, porque el rey llegaba desde Hanyang,
  se llama así por **Chang'an** y es **más grande que Namdaemun**, o sea la
  puerta de muralla más grande del país; el **화홍문** es puerta de agua,
  puente y puesto militar a la vez, y fue la tercera obra más cara de la
  fortaleza; el **우화관** era la casa de huéspedes oficial y se reabrió en
  **2024**, ciento diecinueve años después; y el **수원남문시장** no es un
  mercado sino **nueve**, el conjunto más grande de Gyeonggi, con 220 años y
  fundado por el mismo rey que la muralla. Se corrige de paso el orden del día:
  entre la muralla y el pollo estuvo el palacio, que no se contaba.

  Privacidad del día 6 (`blog.RQ005`): en la foto de la mesa se han
  **mosaicado dos caras** de la mesa de al lado —una con gafas, perfectamente
  reconocible a 844 px—. En la del mercado no hizo falta: comprobado al 400 %,
  lo que parecía una cara de frente es un cogote. Y se descarta la foto del
  rótulo de la parada de autobús climatizada, que lleva dos teléfonos
  impresos.

  Del día 9 entran once, y con ellas una **corrección de bulto**: el post
  decía «seis cabinas» en el título, en la tabla y en la ficha, y las fotos
  demuestran que fueron **siete** — a las 10:35 se sella en
  **광나루자전거공원**, todavía en Seúl, y faltaba en la lista. Entran las bicis
  cargadas esperando en una acera de Mapo, el carril del Han bajo un viaducto
  con su «20» pintado en cada sentido, el sello del 광나루, la presa de
  **팔당댐** —cuyas coordenadas se comprobaron contra OpenStreetMap: el punto de
  la foto está a menos de 300 m del muro—, un **túnel de ferrocarril** con
  doble línea amarilla, el **puente de tablas** de la vía verde, el 쉼터 con su
  ciclista de hierro, el **panel de los cuatro ríos**, un autorretrato de la
  tarde y la cena entera de Yeoju: la pared de precios y la mesa con la
  parrilla en marcha.

  Dos cosas que el día 9 **no** puede dar, y se dicen: **no hay ninguna foto
  dentro de la cabina de 이포보** —las dos de las 16:22 y las 16:25 son del
  azud desde la otra orilla—, y el autorretrato llegó por WhatsApp **sin
  metadatos**, así que el pie no dice dónde se hizo en vez de inventárselo. La
  pared de precios se publica **sin atribuirla al 목구멍**: la foto no tiene
  rótulo y su GPS cae a dos kilómetros de la de la mesa, así que se describe lo
  que se ve y nada más.

  Privacidad del día 9 (`blog.RQ005`): el panel de los cuatro ríos llevaba
  **ocho teléfonos legibles** —los dos de emergencias y los seis de los
  talleres de 양평—, mosaicados en bloque. En el resto no hizo falta: en la
  cabina de 광나루 los únicos coches están lejos y sin matrícula legible, y en
  la cena solo salimos los tres.

  Del día 10 entran dos **a petición expresa**: faltaba una foto por cabina y
  había tres cabinas con dos fotos. Ahora están el sello de **강천보** de cerca
  y la cabina de **충주탄금대**, la que cierra el carril del Namhangang.

  Criterio del día 8: no hizo falta difuminar nada (`blog.RQ005`), porque las
  únicas caras son las de los tres y el único tercero es un ciclista de
  espaldas y lejano en la foto de la pérgola. Y se **descartan** las cuatro
  fotos de las letras gigantes de **SEOUL**: su GPS cae en el centro de la
  ciudad, a quince kilómetros de donde el post sitúa esa mañana, y no hay
  manera de verificar cuándo se dio ese paseo, así que no entran.

- **Tercera tanda de fotos** (`blog.RQ010`), **44 más**, que completan los
  días 13 a 24: el campo de 핑크뮬리 y la cena de Daegu; el día de descanso
  entero —Haeinsa, la Tripitaka, el hanbok, Seomun—; Dodongseowon de día y su
  festival de luz de noche; el mirador de 구름재 y el panel de la batalla del
  saliente del Naktong; la pasarela volada sobre el Nakdong y el 한식뷔페 de
  Yangsan; **el final de la ruta** —la última cabina, el certificado con la
  medalla, la devolución de las bicis y Haeundae al atardecer—; el templo del
  mar, Gamcheon, Huinnyeoul y los drones; la Olive Young de Seomyeon con el
  botín de cosmética extendido en la cama; el KTX, la corte de Joseon de la
  T1 de Incheon y el plato combinado de la A-3.

  Las decisiones de privacidad de esta tanda (`blog.RQ005`): en el
  certificado del 국토종주 se han tapado **el nombre, el número de
  certificación y la fecha** —el documento lleva impreso el día exacto, que
  es justo lo que no se publica (`blog.RQ008`)—; en la cena de celebración se
  difuminaron **ocho caras** de quien cenaba al lado; en la foto del taller
  de bicicletas se borraron **los dos teléfonos de los rótulos** y las caras
  de dos personas que pasaban; y en el teléfono escrito en el muro del hotel
  del bosque hubo que repetir el difuminado hasta que dejó de leerse. Para
  texto grande, la máscara elíptica con `-blur` no basta: hay que mosaicar.

  De revisar las fotos a tamaño completo salieron además **tres
  correcciones** al texto ya publicado: el día 15 no tuvo «el recinto
  iluminado» sino un centenar de esculturas de luz en el prado —y la
  proyección sobre el ginkgo solo se hace viernes y sábado, que es por lo que
  nos la perdimos—; el día 17 es la jornada **en bici** con menos fotos, no
  la del viaje entero; y el día 21 es el día con menos fotos **de los pasados
  en Corea**, porque los días de avión bajan de ahí.

- **El mapa de la ruta, publicado en el propio sitio** (`blog.RQ011`), en
  `/mapa/` y enlazado desde la portada y desde la cabecera: los cinco
  carriles bici oficiales por colores, el **trazado real reconstruido con el
  GPS de las fotos** de cada jornada, las **31 cabinas** con las que se
  sellaron marcadas aparte, los **8 alojamientos** con su precio y los puntos
  que se fueron guardando en KakaoMap. Tres fondos de mapa (relieve, callejero
  y satélite) y leyenda.

  Hasta ahora ese mapa solo existía servido desde una Raspberry Pi de casa.
  Ahora lo sirve GitHub Pages como el resto del blog, así que no depende de
  que haya luz en el salón.

  Lo que no se publica: el mapa de trabajo del que sale está **fechado** —
  pistas por día de calendario, hora exacta de cada sello, noche de cada
  alojamiento—, así que la página la genera
  `_tools/generar-mapa-publico.py`, que coge solo las coordenadas, traduce
  **todas** las fechas a «día N», tira los campos internos del proceso (la
  distancia entre la foto y la cabina, cuándo se guardó cada punto) y
  **aborta sin escribir nada** si en la salida queda algo con forma de fecha.
  La fecha de salida del viaje se le pasa por argumento: es el único dato que
  convierte un día de calendario en un número de jornada y no está escrita en
  ningún fichero del repositorio.

- **Segunda tanda de fotos** (`blog.RQ010`), **23 más**: el avión y el salto
  largo, el robot Taekwon V, Bukchon, Changdeokgung con sus 잡상 y su 책가도,
  el cambio de guardia de Gyeongbokgung, el 거북선 de 충무공이야기, Gwangjang,
  la Starfield Library, la muralla de Hwaseong, el papelito con los dos
  asadores de Suwon, la Torre N y el día de la DMZ entero —Gamaksan, la
  locomotora de Jangdan, las cintas de la alambrada, las letras del tercer
  túnel y la sala inmersiva de 통일촌—.

  Cada foto se ha revisado a tamaño completo antes de publicarla, y de ahí
  salieron tres decisiones: el cambio de guardia **se recortó** para dejar
  fuera a los veinte espectadores de la primera fila (y a los ocho que
  quedaban dentro del recorte se les difuminó la cara); en Gwangjang se
  difuminaron **once caras** de quien comía al lado; y en dos fotos de la DMZ
  se difuminó **la tarjeta de la excursión**, que llevaba a la vista un
  nombre y un número de teléfono (`blog.RQ005`).

- **El blog tiene fotos** (`blog.RQ010`). Primera tanda, **24**: la salida
  delante del ayuntamiento, la puerta de embarque, la primera cena, y sobre
  todo **las cabinas de certificación** —diecisiete, de las treinta y cinco
  de la ruta— cruzando el GPS de cada foto con las coordenadas de cada
  cabina y quedándose con las que están a menos de 40 metros. Más el hito de
  la meta con sus 633 km.

  Con su andamiaje, que es lo que permite seguir añadiendo sin pensárselo:
  `_includes/foto.html` (un `figure` con pie en Markdown, `loading="lazy"` y
  el tamaño declarado para que el texto no salte al cargar) y
  `_tools/preparar-foto.sh`, que reescala, **quita el EXIF entero** —las
  fotos del viaje llevan coordenadas y hora exacta, las dos cosas que este
  repositorio no publica— y escribe la línea de `include` ya medida.

  Y una decisión que vale para todas las que vengan: los tres del viaje
  salen a cara descubierta, pero **la gente que aparece de fondo sin haberlo
  elegido se difumina** — con una máscara elíptica suavizada, no con un
  recuadro borroso, que canta más que la propia cara. En un asador o en un
  mercado no se puede hacer una foto sin que salga alguien más, y eso no
  convierte a quien cenaba en la mesa de al lado en parte de la crónica.

- **Tema oscuro** (`blog.RQ009`). El sitio respeta el `prefers-color-scheme`
  del sistema operativo o del navegador —sin JavaScript, solo con la media
  query— y añade un botón fijo abajo a la derecha para forzar claro u oscuro,
  con la elección guardada en `localStorage` y aplicada antes del primer
  pintado, de modo que no hay destello blanco al cargar. La preferencia del
  sistema manda mientras el lector no elija nada.

  Minima 2.5 compila sus colores regla a regla y **no tiene el gancho
  `custom-head.html`** de las versiones 3.x, así que ha habido que
  sobrescribir `_includes/head.html` entero —con una nota en el propio
  fichero: es lo primero que hay que revisar si cambia la versión del tema— y
  escribir la paleta oscura como sobrescritura explícita de las reglas de
  minima que pintan, en un mixin que se aplica por media query y por atributo
  `data-tema`.

- El día 23 cuenta el **«왕가의 산책»**, el pase de la corte de Joseon en la
  terminal 1 de Incheon: quién es cada personaje —el 홍곤룡포 del rey con su
  dragón de cinco garras frente al del príncipe heredero, que tiene cuatro;
  las 여령; el 위장; los dos quitasoles, 홍양산 y 청양산—, que es gratis, que
  hay dos pases al día (11:00 y 14:00) y que está **pasado el control de
  pasaportes**, que es el dato que decide si llegas a verlo o no.

- El día 22 cuenta **la casa-santuario del último alojamiento**: la dueña y su
  hermana son fans de **이찬원 (Lee Chan-won)**, el pasillo está forrado de
  pósteres, vitrinas y un traje de escenario enmarcado, y les hizo
  suscribirse a su canal, les hizo las fotos y les regaló un álbum a cada
  uno. Con el dato que da la vuelta a la anécdota: **no es K-pop, es trot**
  —el género popular coreano—, y el cantante se hizo famoso quedando séptimo
  en *Mr. Trot* en 2020. El nombre salió del propio cartel del club de fans
  que aparece en la foto.

- **Los sitios donde se cenó empiezan a tener nombre y enlace a Naver Map.**
  Esta tanda cubre:
  - Día 6: **진미통닭**, en la calle del pollo frito de Suwon (정조로800번길
    21), con su carta de pollo entero y las dos bandejas, frita y 양념.
  - Día 8: **정다운식당** (희우정로 27, Mapo), con el **영양버섯솥밥** de
    cuatro setas que se recordaba sin nombre.
  - Día 9: **목구멍 여주점** (여양로233번길 5-26) y su lema, *«숙성이고
    나발이고 좋은 고기가 맛있습니다»*.
  - Día 11: **명문가마솥식당** (호계길 4, Mungyeong), el comedor de pueblo
    del 갈비탕, con la aclaración de que el caldo era 갈비탕 y no *gomtang*.
  - Y enlace de Naver Map en los que ya estaban nombrados: el asador del
    día 3, Tosokchon el día 5, Poem el día 7, los mercados de Seomun
    (día 14) y Bupyeong (día 19), el Poem de Busan el día 20 y los dos del
    día 22. El del día 19 además tiene nombre por primera vez:
    **부평깡통시장**, que el post dejaba en «el mercado nocturno».

  Quedan sin identificar las cenas de los días 13, 15 y 18: las fotos no
  dejan ver ningún rótulo y el GPS no se acerca lo suficiente a un solo
  candidato. Se prefiere dejarlas sin nombre antes que acertar por
  probabilidad.

- El día 7 se cuenta **en el orden en que pasó**. **Imjingak no fue la última
  parada: fue la de mediodía**, a las 12:12, y allí están la locomotora
  acribillada de la estación de Jangdan y las cintas de la alambrada. La
  última parada, a las 16:15, fue **통일촌 (Tongilchon)**, el pueblo agrícola
  que está dentro de la zona de control civil, con su sala inmersiva. Y se
  añaden la cena en Myeongdong y el bingsu en **포엠 (Poem)**, 명동4길 13 —
  que resulta ser la casa madre del Poem de Busan del día 20, enlazados
  ahora el uno con el otro.

- El día 9 cuenta **cómo se perdió el grupo** entre la cabina del museo de
  Yangpyeong y la de la presa de Ipo: el «nos vemos en el camino», los 17 km
  de desvío, la ronda de llamadas y por qué hubo que seguir hasta Yeoju de
  noche (en Ipo no hay nada). Reconstruido con las horas del chat del grupo
  y el GPS de las fotos, y con las dos lecciones que deja.

- El día 3 cuenta **dónde fue la primera cena**: **다올 숯불구이 명동점
  (DAOL)**, 명동8길 8-11, un asador de carbón de Myeongdong elegido en el bus
  desde el aeropuerto. Qué se pidió —tiras de ternera, panceta, los banchan,
  el ssamjang, el ajo crudo, cerveza Terra— y el rango de precios de su
  carta, que explica los 107.000 wones. Identificado por el enlace de Naver
  Map que circuló por el grupo, que resuelve a esa ficha exacta.

- El día 5 se reordena a como pasó y se completa:
  - **Tongin** pasa a tener sección propia, con el picoteo de las 11:46.
  - **토속촌 (Tosokchon)**, el asador de pollos con la cola en la puerta por
    el que pasaron de largo, y lo que les dijo un español que salía. Se deja
    escrito que la mención a la guía Michelin **no se sostiene**: el sitio no
    figura en ella.
  - **Deoksugung** y el chaparrón que les mandó al metro, que faltaban.
  - **Gwangjang** se amplía con lo que se comió de verdad: 순대, 떡볶이,
    돼지껍데기 y 어묵 con su caldo, además del bindaetteok y el mayak gimbap
    que ya estaban.

- El día 22 pasa de ser solo el del KTX a contar el día entero: la cita de
  **bótox** en una clínica de Myeongdong (12:48), la comida en el **명동교자
  본점** —퇴계로 129, en la guía Michelin de Seúl, carta de cuatro platos,
  kalguksu 12.000 y mandu 13.000 wones, kimchi de ajo y fideos de balde— y la
  última cena en dos tiempos: **mandus callejeros** a las 18:57 y **barbacoa
  coreana en 조박사등갈비** (퇴계로16길 8) a las 19:30, un sitio de barrio sin
  un solo turista dentro, con la carta y el **후식** de 누룽지탕 o 잔치국수.
  Los dos restaurantes se localizaron cruzando el GPS de las fotos con Naver
  Map: 8 m y 7 m de error respectivamente.

- El día 20 añade el **bingsu de té en 포엠 (Poem)** —명동포엠 부산직영점,
  해안산책길 10—, justo en el arranque del sendero de Huinnyeoul: 10,68 € para
  dos, y qué es un bingsu.

- El día 24 cuenta el **almuerzo del camino**: el restaurante **Marino**, en
  Honrubia (Cuenca), a pie de A-3, con un plato combinado de huevo, patatas,
  panceta, morcilla y chorizo a la parrilla —la versión española de la
  barbacoa coreana— más palmera de chocolate y café. Los **55,50 €** son de
  esa comida, no de transporte. Localizado por el GPS de la foto, a unos 22 m
  de la ficha del restaurante.

- El día 20 cita el **갈치 (galchi), el pez sable frito**, que venía en el
  pescaíto frito de Jagalchi y estaba en temporada: 28.000 wones para tres, y
  mejor bocado que el marisco caro.

- **La gente que nos encontramos**, que es lo que de verdad se cuenta después:
  - Día 12: el **cocinero de la barbacoa** tenía un amigo español y se acercó
    a contarnos que la mejor carne de su vida fue un **chuletón de vaca
    gallega comido en Valencia**. Nos invitó a **dos trozos de lo que él
    decía que era la mejor vaca de Corea** — dos piezas gruesas y veteadas,
    nada que ver con la falda fina que habíamos pedido.
  - Día 16: a mediodía, en un **CU** de la ruta, el dependiente **hablaba algo
    de español** y acabó **invitando a café recién hecho a los tres**, con
    leche fresca para cortarlo.
  - Día 10: en el bunsik de Mokhaeng-dong **se asombraron de que fuéramos
    españoles**; por allí no pasan turistas.
  - Día 18: el té del día de la llegada a Busan fue en un **Mixue**. Se
    explica qué es la cadena, con los datos verificados en su ficha: china,
    de 1997, helado y tés, **59.823 locales** a cierre de 2025, la mayor del
    mundo por número de tiendas.

- `blog.RQ008` detecta ahora las fechas escritas en la forma **«del N al
  N»**, sin nombre de mes. Así se habían colado las noches de Seúl en las
  entradas de los días 1 y 3, que el patrón anterior no veía. Las dos
  corregidas. El ejemplo se escribe con N y no con los números reales: un
  requisito de privacidad no puede documentarse citando el dato que
  protege.
- El día 17 cuenta dos cosas que faltaban: **The Terrazzo fue el segundo y
  último hotel al que se llegó sin reserva** —enlazado desde la entrada de
  alojamiento, que hasta ahora solo nombraba el primero— y el buffet tiene
  nombre: **다담뜰한식뷔페 양산점** (물금읍 가촌로 171), **12.000 wones por
  adulto**, que por tres son los 36.000 wones del apunte. Allí se probó el
  **식혜**, el agua dulce de arroz; el resto de platos ya se venían comiendo
  desde el primer día. Localizado por el GPS de la foto de la cena, a unos
  siete metros de la ficha de Naver Map.
- `blog.RQ008` nuevo, con su test: comprueba las seis vías por las que se
  escapaba una fecha —permalink, layout, portada, nombre de fichero, front
  matter y prosa—. Verificado en negativo: las ocho comprobaciones fallan al
  reintroducir cada fuga.

- El día 16 identifica la **«cena picosita»**: era **닭갈비** en el
  **복면닭갈비** (천주로 1069, Buk-myeon, Changwon), un restaurante con **un
  solo plato en la carta**. Dos raciones de 17.000 wones —cada una pensada
  para dos personas— dan los 34.000 del apunte. Se añade qué es el dakgalbi,
  la tabla con la conversación real por traductor con la camarera y el aviso
  de que el picante no se puede ajustar. Verificado cruzando el GPS de la
  foto del plato (35,3464 N / 128,6070 E) con la ficha de Naver Map, el
  horario 11:00–20:30 y el precio de su carta.
- Entrada temática nueva: **dónde dormir en el 국토종주**. El método de buscar
  alojamiento el mismo día, por qué Booking no tiene oferta en los pueblos
  pequeños, por qué KakaoMap la muestra pero exige cuenta de KakaoTalk para
  reservar, y cómo se consigue habitación presentándose en la puerta.
- Llegar sin reserva pasó **dos veces en once etapas**, no «varias», y lo que
  dan al registrarte es **una tarjeta**, no una llave.
- El día 15 cuenta la cena de barbacoa de hanwoo y, sobre todo, que su hotel
  fue **el primero al que llegaron sin reserva**: había sitio, y poco después
  el hotel se llenó. Enlazado desde la entrada de alojamiento, que añade el
  consejo de llegar con luz.
- El día 11 corrige las manzanas: se compraron en el mercadillo de 문경 사과
  pero se comieron más adelante, en una tienda 24 h, con noodles instantáneos,
  huevos, rábano encurtido y sándwiches, antes del baño de pies.
- El día 10 cuenta la cena que faltaba: el bunsik **황금분식** al otro lado
  del río, en Mokhaeng-dong, con la comanda exacta y los precios leídos de la
  foto de su carta: 26.500 wones de comida para tres, 17 €. Y el apunte de
  que el agua en Corea siempre es gratis. Enlace directo a su ficha de Naver
  Map, ya verificada, y dirección oficial (행정11길 40).
  Antes el texto especulaba con que habían cenado en una tienda 24 h.
- El día 8 aclara que el certificado final **no se recoge en la oficina de
  Incheon** sino en otra parecida en Busan, y añade la comida en un CU entre
  las dos esclusas del canal Ara.
- **El diario queda completo**: días 19 a 24, de Busan al regreso a casa.
  Haedong Yonggungsa y Gwangalli, Gamcheon y la lonja de Jagalchi con los
  drones de Gwangalli, el día flojo, el KTX de vuelta, la última mañana y el
  balance final.
- `blog.RQ001` comprueba ahora que **no falte ninguna de las 24 jornadas**.
- Días 15 a 18, hasta la meta: Dodongseowon y su espectáculo nocturno, el
  truco de cambiar de orilla en Haman, la víspera en Yangsan y el día final
  con el certificado, la devolución de las bicis y Haeundae.
- Días 12, 13 y 14: el museo de la bicicleta de Sangju y el paso al Nakdong,
  la llegada a Daegu, y el día de descanso con Haeinsa y el mercado de Seomun.
- Tres etapas nuevas en bici: día 9 (Seúl → Yeoju por la vía verde), día 10
  (Yeoju → Chungju por el Namhangang) y día 11 (Chungju → Mungyeong, con
  Ihwaryeong y el baño de pies termal).
- El día 8 distingue la **cabina** (la caseta roja donde sellas tú mismo) del
  **centro de certificación** (la oficina de al lado donde se emite el
  pasaporte), que el texto confundía.
- El canal Ara queda **a la izquierda** en el sentido de la marcha, no a la
  derecha, y el día se cierra con la barbacoa coreana cerca del alojamiento.
- Se quita la talla de las bicicletas de la entrada del día 8: es un dato
  personal de los tres y no aporta nada al relato.
- El día 4 incorpora el espectáculo nocturno que faltaba: la fuente del
  puente de Banpo (달빛무지개분수) sobre el río Han y las islas de Sebitseom.
- El día 5 incorpora la **Starfield Library** (별마당 도서관) del COEX, que se
  había quedado fuera: estanterías de trece metros, entrada gratuita y enlace
  a la página oficial.
- La comida casera del día 4 se sitúa en una callejuela de Insadong, con
  enlace a Naver Map del barrio. No se nombra el restaurante porque no se
  pudo identificar: el GPS de la foto cae en un portal sin restaurantes y el
  más cercano no encaja ni con el interior ni con el menú único.
- El día 4 cuenta la comida casera de menú único que se habían quedado en una
  línea suelta: 29.700 wones los tres, en su sitio cronológico (antes de
  Bukchon) y con la comparación con la merienda, que costó un 26 % más.
- El día 3 explica cuál de las dos aplicaciones de mapas usar para qué:
  Naver Map a pie, KakaoMap en bici, y por qué conviene registrar cuenta en
  las dos (los favoritos).
- El día 3 compara las tres formas de bajar de Incheon al centro (metro
  ~4.900 wones/persona, bus 17.000, Uber 48.000-60.000 el trayecto) y explica
  por qué cogimos el bus pese a no ser la opción sensata.
- `blog.RQ006` valida también los enlaces Liquid `post_url` entre entradas.
- La portada lista las jornadas **en orden, del día 1 en adelante**, en vez
  del orden inverso que trae el tema por defecto, y separa las entradas
  temáticas en su propia sección.
- Cada entrada diaria enlaza con la **anterior** y la **siguiente**, para
  poder leer el viaje entero sin volver al índice.
- Requisito `blog.RQ007` y su test para que ese orden y esa navegación no se
  puedan romper sin que salte CI.
- Gate 5 de CI: **se construye el sitio en cada PR**. Hasta ahora un error de
  Liquid o de SCSS solo habría aparecido al desplegar, porque `pages.yml`
  solo corre en `main`.
- Las tiendas 24 h **no tienen baño**; en cambio la ruta tiene servicios
  públicos continuamente, que es el dato que de verdad sirve en bici.
- Aviso de vigencia destacado al principio de la entrada del presupuesto:
  los precios son de septiembre-octubre de 2026 y hay que leerlos como orden
  de magnitud, no como tarifa.
- Referencia de precios de bótox en España (150-350 € por zona, 300-450 € el
  tercio superior) para que los 110 € de Seúl signifiquen algo, con fuentes.
- Siete entradas diarias nuevas, del día 1 al 7: los dos días de viaje hasta
  Corea, la llegada a Seúl y los cuatro días de la capital (centro histórico,
  mercados, Suwon y la DMZ).
- Entrada temática con el presupuesto real del viaje, a partir de las cuentas
  compartidas del grupo: totales por concepto, media por persona y día, y
  precios sueltos (bicis, hoteles de etapa, cenas, transportes).
- Apartado nuevo sobre el premio del final: el certificado `국토종주 인증서` que
  expide K-water en el centro de certificación del Nakdong y la medalla
  (12.000 wones cada una).
- Apartado sobre el tratamiento de medicina estética en Seúl (110 € por
  cuatro zonas), un precio real difícil de encontrar documentado.
- Apartado sobre las compras del final (Olive Young, Daiso) y el truco del
  equipaje facturado: ir solo con mochila a la ida deja libre el bulto de
  bodega para volver con una maleta comprada allí por 10.000 wones.
- Las dos cenas «de capricho» de Busan — la barbacoa de celebración y el
  marisco de la lonja — dejan de mencionarse de pasada y pasan a tener sus
  cifras.
- La entrada del presupuesto incorpora el gasto individual en tiendas 24 h
  (CU, GS25, 7-Eleven), que no estaba en las cuentas compartidas y pesa 10-20 €
  por persona y día, más un apartado propio para la lavandería —lavadora Y secadora,
  gratis con solo pedirlas, pero con 30 min de lavado y 45 de secado y la
  máquina compartida, así que hay que estar con la alarma— y un
  presupuesto final realista de 2.300 € por cabeza.
- **Quinta tanda de fotos** (`blog.RQ010`), **seis más**, todas de mesa y de
  gente. Cuatro son cenas que faltaban: la **cena de Myeongdong** del día 7
  —mesa de formica, sillas de escay y cuencos de sopa, con el GPS de la foto
  cayendo en Myeongdong— y el **bingsu de mango con gofre del 포엠** esa misma
  noche; del día 14, los **rollos de panceta** en la plancha del puesto y los
  tres **cenando sentados en el suelo del mercado de Seomun**, con las
  bandejas apoyadas en un tablón delante de una persiana cerrada; y del día
  16, el **dakgalbi ya hecho** quince minutos después de la foto del crudo que
  ya estaba publicada.
- **El cuarto de la foto**, apartado nuevo en el día 12 (`blog.RQ010`): el
  **ciclista coreano** con el que el grupo no dejaba de coincidir, y la foto
  de los cuatro abrazados en la pasarela del **상주상풍교**. La foto no estaba
  localizada: se encontró barriendo las hojas de contacto día a día, y el
  sitio sale del GPS de la propia imagen —36.49881, 128.26584, a diez metros
  de la cabina de 상주상풍교, catorce minutos después del sello de las 10:12—.
  Lo que no se puede verificar se deja marcado como lo que es: que se cruzaron
  **en varias paradas y en días distintos** es recuerdo del grupo, no hay más
  fotos suyas en el resto del corpus.

  Privacidad de esta tanda (`blog.RQ005`): **seis caras de fondo**
  mosaicadas —una en la cena del mercado de Seomun y cinco en la mesa de al
  lado del asador de dakgalbi—, y comprobadas a 200 % de zoom, porque con
  `-blur` a esos tamaños se seguían reconociendo. Se **descartó** una foto del
  día 21 que no era de cena sino el cartel del wifi del hotel, con usuario y
  contraseña legibles.

  Y un hueco que toca documentar en vez de rellenar: **los días 1, 2, 4, 5 y
  21 no tienen ninguna foto de cena**. No es que no se publique: es que no
  existe en el corpus. Barriendo el EXIF de los cinco días, el 1 y el 2 no
  tienen **ninguna** foto después de las 18:00; la tarde del 4 es la fuente de
  Banpo y la luna gigante; la del 5, la biblioteca de Starfield y las manos
  doradas del Gangnam Style; y del 21 solo hay el mercado de Bujeon a
  mediodía. La pizza de aquella noche no se fotografió.
- **Sexta tanda de fotos** (`blog.RQ010`), **seis más**, para los tres días de
  ida, que eran los más flacos del blog. El día 2 sube de 2 a 4 con **la
  cubierta de la T4** vista desde la calzada de acceso —las ondas de chapa,
  las vigas amarillas y el intradós de bambú— y, **diez segundos después** por
  la misma ventanilla, **los tres en el coche** camino del aeropuerto. El día
  3 pasa de 2 a 6: la **escala de Hong Kong** con las colas verdes en la
  plataforma, el **andén 5B-4** del bus 6001 con el billete en la mano, el
  **butacón del bus** del aeropuerto —que el texto prometía y no demostraba— y
  la primera tarde en Seúl con **la torre de Namsan** al fondo. El día 1 se
  queda en 2 y no es por pereza: su carpeta tiene **cinco fotos en total**, y
  son dos escenas.

  De esa última salió un apartado nuevo: en la cuesta hacia Namsan hay
  **chapas de bronce con dos huellas de pies, el rótulo 재미로 y la palabra
  PHOTO SPOT**, puestas donde hay que colocarse para que la torre salga
  encajada entre los edificios. Se lee en la propia foto.

  Y el día 1 gana la cuenta atrás de la salida, que estaba entera en el grupo
  de WhatsApp y no se había usado: **11:48** «pa las doce estoy en el
  ayuntamiento», **11:52** «aquí tienes la camiseta», **11:57** el primer
  «¡disfrutar muchísimo del viaje!», **12:00** «¿estáis ahí ya?» — «sí, en la
  puerta». La foto del ayuntamiento es de las **12:03:18**.

  Privacidad de esta tanda (`blog.RQ005`): en el andén del aeropuerto se
  mosaicaron **la cara del conductor**, visible por la puerta del autocar, y
  **la fecha del día que el panel de la parada llevaba impresa** (`blog.RQ008`)
  — la primera vez que una fecha del viaje aparece dentro de una foto y no en
  el texto.

- **강정고령보 en el día 13** (`blog.RQ010`), **4 fotos más** y tres secciones
  nuevas para una parada que el post mencionaba de pasada («la presa más
  vistosa de todas, con un edificio-mirador muy aparatoso») y de la que no
  había ni una sola foto. Entran la **cabina de 강정고령보** con el sello
  morado recién dado y el pasaporte abierto en la página de aguas abajo (las
  **15:21**, verificado por EXIF), la **piedra del 우륵교** con el mástil del
  mirador y la cubierta del 디아크 al fondo (las **15:23**), el **디아크** de
  frente y la **presa con la carpa de cemento** en primer plano.

  Lo que se documenta, con la fuente de cada dato: la presa mide **953,5 m**
  (833,5 fijos + 120 móviles) y es **la más larga de las 16** del plan de los
  cuatro ríos; dos compuertas de **45 × 11,6 m**; **1.500 kW** de
  minihidráulica para unos **3.000 hogares**; **317.900 millones de wones** de
  coste; y está catalogada como una de las **doce vistas de Daegu**. Todo el
  conjunto está diseñado sobre la cultura de **대가야**: el mirador **탄주대**
  imita la **cerámica gaya y el 가야금**, y el **낙락섬** es una isla con forma
  de rueda dentada por los nueve municipios de Dalseong. El **디아크** es
  **The ARC, *Architecture of River Culture***, de **Hani Rashid**, **3.761
  m²** en sótano y tres plantas, premiado en los **한국건축문화대상 de 2014**,
  y su forma son **un pez saltando** y las ondas del **물수제비**, la piedra
  que rebota en el agua — de ahí la carpa de cemento de la orilla.

  Y el nombre del puente, que se lee en la placa verde de la foto: **우륵교**,
  por **우륵 (于勒)**, el músico de la corte de 대가야 que compuso las doce
  piezas del 가야금 por encargo del rey 가실, se pasó a Silla cuando su reino
  cayó y acabó aceptando que le recortaran la obra a cinco piezas con el
  «alegres pero no lascivas, tristes pero no desgarradas» que en Corea se
  sigue citando.

  Método (`blog.RQ003`): los nombres de las tres presas que faltaban y sus
  distancias (**23 km** a 달성보, **38** a 합천창녕보, **55** a 창녕함안보)
  salen de ampliar la página del pasaporte en la propia foto, igual que el
  rótulo **강문화관 디아크** de la pared del edificio. Las dos fotos del 디아크
  y de la carpa vienen del grupo de WhatsApp y **no llevan EXIF**, así que se
  publican sin ninguna afirmación de hora. Privacidad (`blog.RQ005`): en la
  foto del 우륵교 se mosaicó **la cara del ciclista que estaba junto a la
  puerta de la cabina**, el único desconocido reconocible del lote.

- **El día 20 pasa de cuatro fotos a doce** (`blog.RQ010`) y gana tres
  secciones: la lonja de **자갈치시장 a primera hora**, la **pared de los
  peces de 감내아랫길** y el **영도대교**, el puente levadizo.

  Las fotos nuevas son **dia-20-jagalchi-por-la-manana** (la mascota y el
  mural de la entrada, 09:48), **dia-20-el-pescado-por-platos** (los cajones
  con el pescado puesto por bandejas), **dia-20-gamcheon-y-el-mar** (el
  mirador con el puerto al fondo, 11:21), **dia-20-los-peces-de-los-deseos**
  (la esquina de las tablillas, 12:57), **dia-20-las-almejas** (los 80.000
  wones en la mesa amarilla, 14:33), **dia-20-el-arco-de-los-75-grados**
  (15:21), **dia-20-la-ventana-de-huinnyeoul** (17:06) y
  **dia-20-fall-in-gwangalli** (19:03).

  Del **영도대교** se cuenta lo que explica el arco: es el primer puente que
  unió Busan con una isla y el primer levadizo de una sola hoja del país, el
  único que queda; se abrió el **23 de noviembre de 1934** como 부산대교 con
  **60.000 personas** mirando; se levantaba de dos a siete veces al día hasta
  que lo pararon en **septiembre de 1966**; es **monumento municipal número
  56** desde **2006**; y desde la reconstrucción (reapertura el **27 de
  noviembre de 2013**, **214,8 × 25,3 m**) vuelve a levantar su hoja de
  **31,3 m y 590 toneladas** hasta los **75°** en unos dos minutos, una vez
  por semana. Con el fondo que no sale en las postales: los desplazados de la
  guerra que iban allí a buscar a su familia, los adivinos que vivían de ello
  y la canción «굳세어라 금순아».

  De **감천문화마을** se completa el origen —no solo refugiados, también los
  creyentes de **태극도**, que le dieron al barrio su nombre antiguo,
  태극도마을— y se añaden las cifras: **3,08 millones de visitantes en 2019**,
  murales desde **2009** (estudiantes de **동서대** y vecinos, 마을미술
  프로젝트), «pueblo cultural» en **febrero de 2010**, **500 personas en 25
  visitas** de funcionarios extranjeros entre **2012** y **2018**, y el
  **공간문화대상** presidencial de **2016**. Del espectáculo de drones se
  nombra lo que es: el **「광안리 M 드론라이트쇼」** del distrito de 수영구,
  el primer espectáculo de drones permanente del país, una sesión semanal de
  unos doce minutos, gratis, con tema distinto cada semana.

  Método (`blog.RQ003`): el orden del día se reconstruyó con el **GPS del
  EXIF** y geocodificación inversa contra OpenStreetMap, no de memoria — así
  se vio que a mediodía seguíamos en 감천동 y no en la lonja. La historia del
  puente y la del barrio salen de ko.wikipedia (영도대교, 감천문화마을,
  태극도) y los datos del espectáculo, de su web oficial. Privacidad
  (`blog.RQ005`): la foto de las almejas se recortó por arriba para dejar
  fuera a los dos comensales reconocibles de la mesa de al lado, y la de la
  pared de los peces se recortó por abajo para quitar una pancarta de aviso
  vecinal con **dos teléfonos móviles** y una fecha.

### Changed

- `DavidAnson/markdownlint-cli2-action` sube a v25.0.0. El salto de versión
  es de la acción; la herramienta que de verdad lintea sube de
  `markdownlint-cli2` 0.23.2 a 0.24.0 y `markdownlint` de 0.41.1 a 0.42.0.
  El SHA pineado es el commit al que apunta la etiqueta `v25.0.0` en el
  repositorio de la acción, comprobado uno contra otro, y el gate de linting
  pasa con las 26 entradas tal como están. La tabla de versiones del `README`
  se actualiza con ella.

- **La foto de la Olive Young del día 21 se cambia por la original.** La que
  estaba publicada es un montaje; la buena es la toma de al lado, la misma
  fachada y sin sonrisa. Se publica desenespejada —las dos llegaron volteadas
  por la cámara frontal, con el rótulo «OLIVE YOUNG» al revés—, así que ahora
  el rótulo y la pancarta del 건담베이스 se leen. Nadie reconocible al fondo:
  las dos personas que entran en la tienda están de espaldas.

- **El día 13 gana la historia del libro electrónico.** En el CU de la presa
  de 칠곡보, al buscar la cartera, el libro no estaba: se había quedado debajo
  de la almohada del Sky Motel de Gumi. Vuelta en solitario de **trece
  kilómetros en línea recta** (más por el carril) y **más de veintiséis** entre
  ir y volver, mientras los otros dos seguían río abajo. El hueco está medido
  en las fotos: la última antes de dar media vuelta es de las **10:37** en la
  cabina y la siguiente de las **14:16** ya río abajo, **3 h 39 min** de
  agujero. De ahí sale la rutina del resto del viaje: repasar habitación y
  equipaje dos veces.

- **Dos gates que no miraban donde hacía falta.** `blog.RQ008` comprobaba las
  fechas en la prosa de las entradas, el índice y el `README`, así que una
  página nueva como `mapa.html` entraba sin pasar por ahí: ahora también la
  recorre. Y `blog.RQ006` solo sabía resolver `post_url` entre entradas, de
  modo que daba por roto cualquier enlace a una página del sitio: ahora
  comprueba que exista una página que declare ese `permalink`.

- `actions/configure-pages` sube a v6.0.0. La tabla de versiones del
  `README` se actualiza con ella.

- Quedaban dos referencias numeradas al estándar corporativo, una en
  `pages.yml` y otra en `_config.yml`, que el primer barrido no vio porque
  citaban la norma por su número sin nombrarla. Los comentarios explican
  ahora el porqué en vez de remitir a una regla. Como con las fechas: el
  apunte no reproduce el texto retirado, que si no se queda publicado en el
  sitio donde se cuenta que se ha quitado.

- **Fuera del repositorio toda referencia al estándar corporativo y a la
  empresa.** Aparecían en el `README`, en `CODEOWNERS`, en
  `.pre-commit-config.yaml`, en `.markdownlint.yml`, en `tests/run-all.sh`,
  en `dependabot.yml` y en `ci.yml`. Las prácticas se quedan —un requisito
  por funcionalidad, un test por requisito, gates en CI, dependencias
  pineadas al SHA—; lo que desaparece es de dónde salen. Los encabezados del
  `README`, que eran los de una plantilla corporativa en inglés, pasan a
  castellano como el resto del repositorio.

### Fixed

- **El día 9 no fueron 128 kilómetros.** El pie del 여주보 daba esa cifra y no
  la sostiene nada de lo medido, que da unos **110**. Se queda sin número:
  «al final del día más largo de todo el viaje», que sí lo es. Y el día 8
  pasa de «~67 km» a «~70», para cuadrar con el contador.

- **Fuera lo de contar de dónde salen los datos.** Al lector le da igual el
  método. Se van la hora al segundo «que lo dice el EXIF» del día 2, el
  párrafo del día 3 sobre comprobar en qué huso estaba el reloj al
  reconstruir un viaje con las fotos, y el «las coordenadas de las dos son
  idénticas» del día 9.

- **La bolsa de casa no era el único lujo a bordo** (día 2). En un vuelo de
  esa longitud dieron cena, desayuno y snacks; la bolsa de picoteo era el
  refuerzo, no el menú.

- **La última cena no fue casualidad** (días 3 y 22). Las dos entradas decían
  que volvimos al restaurante de la primera noche «sin planearlo, sin
  acordarnos de que habíamos estado». No es verdad: volvimos a propósito,
  porque la primera nos había gustado tanto que no se nos ocurrió mejor
  manera de cerrar el viaje.

- **Nada es una tontería** (día 5). La estatua del Gangnam Style estaba
  despachada dos veces como «una tontería». Fuera: hay cola para la foto y
  es una de esas cosas que marcan el sitio donde estás.

- **El valle de Ihwaryeong es el que se acababa de subir** (día 11), no el
  que quedaba por bajar. El pie decía «por ese valle se baja».

- **Fuera las coletillas sobre de dónde salió cada foto.** Nueve pies de foto
  repartidos por los días 9, 11, 17, 19, 22, 23 y 24 explicaban que la imagen
  «llegó por WhatsApp y no trae datos». Eso es contabilidad interna, no le
  interesa a nadie que lea: las fotos se quedan, la coletilla se va. Donde
  hacía falta, el pie se reescribe para que siga diciendo lo que sí se sabe
  (el comedor del día 11, el parque del día 17, Incheon y Hong Kong del
  23 y el 24). Se mantienen las menciones narrativas al grupo de WhatsApp de
  los días 1 y 3, que son parte de la historia.

- **Las almejas del día 20 no fueron al aire libre.** El pie decía «en otra
  mesa y al aire libre»; lo segundo no consta. Se queda en «en otra mesa».

- **Los molinos del día 24 no están en la A-3.** Las dos fotos del coche
  —el volante con el camión y la fila de aerogeneradores— llevan
  coordenadas, y caen en la **A-30, la autovía de Murcia, a la altura de
  Pozo Cañada (Albacete)**, a las 14:40. La A-3 fue el tramo de antes, el
  del almuerzo en Honrubia, y eso sí está bien. Tampoco es «a mitad de
  camino»: a esa altura queda ya el último tercio.

- **Dos cosas del día 23.** (1) A las 08:40 no «andábamos por Myeongdong
  delante del alojamiento»: estábamos **dentro, desayunando**. (2) La foto
  de los tres sentados en el avión estaba puesta después de la escala de
  Hong Kong, y es **de las 15:25**, todavía en Incheon y antes de despegar.
  Se pone donde toca.

- **La carta del asador del día 22 estaba redondeada.** La tabla juntaba
  부대찌개, 순두부찌개 y 북어해장국 en un «10.000 – 12.000». El tablón, ya
  fotografiado y legible, dice otra cosa: **부대찌개 12.000** (y mínimo dos
  personas, igual que el 철판제육+된장찌개, que además lleva 180 g), y
  **10.000 clavados** para 해물된장찌개, 북어해장국, 순두부찌개 y 냉면 —dos
  platos que ni siquiera estaban—. Se añaden también los dos **후식** a
  5.000 y el horario, que está en un cartel aparte.

- **El día 17 nombraba un día de la semana.** La frase sobre el buffet decía
  «lo que uno esperaría de una casa coreana un domingo», y con eso cualquiera
  ata el calendario del viaje entero. Queda «una casa coreana cualquiera».

- **La hora del sello de 창녕함안보 (día 16) estaba trece minutos tarde.** El
  día daba las **15:32**, que es la hora de las últimas fotos de esa parada;
  el autorretrato con el pasaporte sellado dentro de la cabina está hecho a
  las **15:19**, y la de la cabina por fuera a las 15:17, las tres en
  35,377 N / 128,551 E. Se corrige a **15:19**.

- **Tres datos del día 15 estaban mal.** (1) La llegada a Dodongseowon no fue
  a las **14:04** sino a las **13:51**: el GPS pone las fotos en 구지서로
  (현풍읍) desde esa hora. (2) El ginkgo no tiene **450 años**: las fichas
  coreanas le dan **unos 400** (alguna, 440), 25 m de alto y 8,8 m de
  perímetro, y se plantó al reconstruir la academia. (3) La academia se
  describía como «una de las cinco más importantes del país», que es una
  etiqueta de prensa turística sin fuente firme; se sustituye por los datos
  verificables: una de las **nueve** inscritas por la Unesco en **2019** y
  **사적 제488호** desde **2007**.

- **El día 15 nombraba el día de la semana.** Decía «nosotros caímos en
  lunes», que combinado con las fechas aproximadas permite deducir el
  calendario del viaje. Cambiado por «entre semana», que es lo que hacía
  falta para entender que nos perdimos la proyección del ginkgo.

- **El día 20 colocaba la lonja a la hora equivocada.** El post decía «a las
  **12:50** estábamos en el mercado de Jagalchi»; el GPS de la foto de las
  12:49 cae en **옥천로, 감천2동**, es decir todavía en Gamcheon. En Jagalchi
  estuvimos dos veces y ninguna a esa hora: un paseo a las **09:48** y la
  comida a las **13:30**, con el marisco a las **14:33**. Reescrito el día
  entero en ese orden. De paso: la visita a Gamcheon no fue de «hora y media»
  sino de casi dos horas (**11:00-12:57**), y los archivos de allí no son 28
  sino **31 de los 75** del día.

- **La hora del segundo sello del día 13.** El post daba las **15:23** para la
  cabina de 강정고령보; el EXIF de la foto del sello es de las **15:21:28**, y
  las 15:23 son las fotos de después, ya en el puente. Corregido en el texto.

- **El reloj de las fotos mentía en la escala, y con él tres párrafos.** El
  día 2 decía que llegamos a Hong Kong «de madrugada, pasada la una», y el
  día 3 que tocamos tierra en Incheon «a las 15:16 hora local». Las dos cosas
  salían de leer el EXIF como si fuera hora local, y no lo era: en las fotos
  de Hong Kong el nombre de archivo da **23:22 UTC** y el EXIF **01:22**, o
  sea **UTC+2** — el móvil seguía en hora española y no cambió de huso hasta
  pillar red coreana. En Hong Kong eran **las 07:22 de la mañana**, y la foto
  lo enseña: luz de día y nubes bajas sobre los montes. Ahora el día 2 cuenta
  las dos horas a la vez, que es lo que de verdad desorienta de una escala
  así, y el día 3 abre con el aviso de comprobar el huso antes de fiarse de
  las horas de tus propias fotos.

- **A las 15:16 ya estábamos en el andén del bus, no aterrizando.** Esa hora
  es la de la foto del **andén 5B-4** de Incheon, con el billete en la mano y
  los trámites hechos, así que el avión había tocado tierra antes. Y «a las
  20:11 estábamos en Seúl» tampoco: a las **17:32** ya estábamos andando por
  la cuesta de Namsan —foto y GPS—, y las 20:11 son las de sentarse a cenar.
  El día 3 pierde dos horas de margen y gana una tarde entera.

- **Las «cincuenta horas de puerta a puerta» eran unas cuarenta y cuatro.** De
  la foto del ayuntamiento (**12:03**) a la del andén de Incheon (**15:16**
  coreanas) hay **44 horas y pico**, no cincuenta. Como el dato exacto depende
  de a qué hora salió cada uno de su casa —y eso no está en ninguna parte—, se
  sustituye por «dos días enteros» en los tres sitios donde aparecía: días 1,
  3 y 23. De paso, el día 1 dejaba de cuadrar consigo mismo: decía que se
  salió «a las diez de la mañana» y la despedida del ayuntamiento es de las
  **12:03**.

- **La primera cena no se eligió en el bus.** El día 3 decía que el
  restaurante salió «de tres o cuatro fichas de Naver Map que nos fuimos
  pasando por el grupo» en el bus del aeropuerto. Las fichas existen y están
  fechadas —**18:43 a 18:56**, ya en Seúl, no en el bus—, son **tres** (un
  DAOL, un Hyodam Kalguksu Dakhanmari y un Deungchon Shabu-Shabu de
  Myeongdong) y **ninguna** es el sitio donde se cenó. Ahora el post cuenta
  eso: que el sitio no se eligió, se encontró andando, con el grupo lleno de
  enlaces que nadie volvió a abrir.

  Nota de método, porque esto afecta a todo lo que salga del chat: las horas
  del export de WhatsApp están en **hora de España**, no de Corea. Se
  comprueba con el día 1, donde el mensaje «sí, en la puerta» de las **12:00**
  va seguido de las fotos del ayuntamiento a las **12:03** del EXIF. Para
  cualquier día en Corea hay que **sumar siete horas**.

- **Los tubos de cobre del día 18 no eran ninguna novedad.** El post decía que
  los extractores de cobre labrado eran «algo que no habíamos visto en ningún
  otro asador del viaje», y lo contradicen sus propias fotos: el del día 8 ya
  sale en `dia-08-el-tubo-de-cobre.jpg` —hasta en el nombre del archivo— y el
  del día 9 sale, subiendo desde la propia parrilla, en la cena de Yeoju.
  Ahora dice lo que de verdad era distinto allí: la cantidad, veinte y pico
  colgando del techo, y el **disco azul numerado** del arranque de cada uno,
  que es el número de mesa (se leen el 15, el 16, el 20 y el 21 en la foto).

- **El día 2 llevaba dos fechas escritas.** Decía de qué día de septiembre
  salíamos de España y en cuál aterrizábamos, con los dos números puestos, y
  eso fija el calendario del viaje entero — que es exactamente lo que
  `blog.RQ008` no publica. Ahora dice lo mismo sin números: «por la mañana» y
  «a la tarde del día siguiente».

- **La primera cena del viaje no fue donde decía el día 3: fue donde la
  última.** El post daba 다올 숯불구이 명동점, que era solo una de las fichas
  de Naver que se pasaron por el grupo en el bus del aeropuerto. La foto de
  esa cena tiene el **mismo tablón de precios, la misma parrilla y la misma
  pared de azulejos firmados** que la del día 22, y su GPS cae a **7 metros**
  del otro: las dos cenas fueron en **조박사등갈비**. Corregido en el día 3,
  con lo que de verdad se pidió (등갈비, costilla de cerdo) y su carta real,
  y contado en los dos posts, que ahora se enlazan: diecinueve días y mil
  doscientos kilómetros entre una cena y otra, en la misma mesa, sin
  habérselo propuesto.

  De paso, la hora: no se cenó «a las nueve pasadas». La foto es de las
  **20:11** y la cuenta se pagó a las **20:53**.

- **En el aeropuerto no había figuras: había actores.** El día 23 describía
  el Korean Traditional Culture Center «con figuras a tamaño real vestidas de
  hanbok», y lo que hay en las fotos es la corte de Joseon representada por
  **personas**, con uno de los tres metido en la fila posándose con ellas.
  Confirmado en las fotos de las 14:15 y en la ficha oficial del
  espectáculo, que dice justamente eso: que hacerse la foto con los
  intérpretes es parte del acto.

- **KakaoMap en bus y metro no es un hueco en la tabla.** La comparativa del
  día 3 dejaba la casilla vacía, como si no sirviera; va solo un poco por
  detrás de Naver Map y se puede usar perfectamente.

- **El último trayecto en coche eran unos 450 km, no 245.** El día 24 daba
  245 km de Madrid a Pilar de la Horadada; por carretera son unos 450, cerca
  de cinco horas, los mismos que la ida que ya contaba bien el día 1.

- **Los 55,50 € del día 24 no eran transporte, eran la comida.** Es el
  almuerzo en el restaurante Marino de Honrubia, 18,50 € por cabeza.

- **La hora del aeropuerto del día 23 era la de la última foto, no la de la
  llegada.** Estuvieron en Incheon desde las 11:59, con horas de margen para
  facturar las maletas nuevas, no desde las 14:35. Y con el tiempo de sobra
  hay dos cosas que contar que faltaban: los robots de las terminales y el
  Korean Traditional Culture Center.

- **En el día 24 no se repostó al final, y los 79 € son de los dos
  trayectos.** Era la gasolina de la ida y de la vuelta juntas, unos 900 km;
  el depósito venía lleno de antes. También se ajusta la hora de llegada a
  casa, que no fue a las ocho.

- **Los 55,50 € del Marino estaban contados como transporte en la tabla de
  presupuesto.** Al ser comida, cambian dos filas: transporte baja a 287,71 €
  y comida sube a 892,79 €. El total del viaje no se mueve.

- **El día 22 no explicaba por qué el tren hace menos kilómetros que la
  bici.** Ahora da los dos números: 387 km de línea de alta velocidad (442 la
  clásica) frente a los 633 del carril bici, que va siguiendo los ríos.

- **Las maletas eran dos, y la de ruedas no era de Daiso.** En Daiso se
  compró una normal, sin ruedas, por 5.000 wones; la de ruedas salió de un
  puesto de los 지하상가, las galerías subterráneas del metro de Seúl, por
  10.000. Corregido en la entrada del día 22 y en la de presupuesto, que
  atribuían las dos cosas a Daiso.

- **La maleta se compró el día 22 en Myeongdong, no el 21 en Busan.** Estaba
  contada en los dos sitios; el apunte de gastos la fecha ya en Seúl, así que
  se queda solo en el día 22.

- **El gasto de cosmética fue de dos días, no de uno.** Los cerca de 300 €
  por cabeza se repartieron entre el día de tiendas en Busan y el día
  siguiente en Myeongdong. Corregido en la entrada del día 21 y en la de
  presupuesto.

- **El bótox fue el último día completo en Corea**, no el penúltimo, y la
  entrada de ese día lo cuenta ahora con su hora; la de presupuesto solo
  llevaba la cifra.

- **El encabezado del día 1 seguía dando la distancia vieja.** El cuerpo del
  texto ya decía unos 450 km, pero el `##` de esa sección no se tocó en la
  corrección anterior. Corregir un dato en la prosa y dejarlo en el título es
  dejarlo publicado.

- El dependiente del CU del día 16 no invitó «a un café»: invitó a **café
  recién hecho a los tres**, y además sacó **leche fresca** por si alguno lo
  quería cortado. La redacción anterior se leía como si el café hubiera sido
  uno solo para tres.

- **Pilar de la Horadada a Madrid son unos 450 km, no 382.** Los 382 eran la
  distancia **en línea recta** entre las dos ciudades, que no es la que se
  conduce. Corregido en los tres sitios de la entrada del día 1.

- La lavandería de Busan fueron **4.000 wones el lavado y 4.000 el secado**,
  no 5.000 y 3.000. Los dos apuntes de Settle Up repartían calderilla entre
  los hermanos; el precio de las máquinas era el mismo. El total, 8.000
  wones, no cambia.

- **El blog ya no publica las fechas exactas del viaje.** Estar tres semanas
  fuera de casa en unos días concretos es un dato personal que no aporta nada
  al lector y que, una vez indexado, no se retira. El viaje se sitúa ahora por
  periodo —«la última semana de septiembre y las dos primeras de octubre de
  2026»— y se organiza por número de jornada, que es lo que de verdad sirve
  para preparar la ruta. En concreto:
  - Las URL pierden la fecha: `/dia-16-la-orilla.../` en vez de
    `/AAAA/MM/DD/dia-16-la-orilla.../`. **Las URL antiguas dejan de
    funcionar**, que es justo lo que se busca.
  - Se sobrescribe el layout `post` de minima para que no imprima la fecha
    bajo el título.
  - Las 24 entradas diarias se renombran y se refechan con su fecha de
    publicación, de modo que ni el nombre del fichero, ni el `feed.xml`, ni
    el `sitemap.xml` delaten el itinerario.
  - La portada ya no muestra el `dd/mm` de cada jornada.
  - `blog.RQ001` pasa a exigir lo contrario que antes: la fecha del fichero
    tiene que ser **posterior** al viaje, no caer dentro.

- Todas las acciones de CI/CD suben de versión mayor en un único lote, para
  que `upload-pages-artifact` y `deploy-pages` no queden descompasadas:
  `checkout` v7.0.1, `upload-pages-artifact` v5.0.0, `deploy-pages` v5.0.1,
  `gitleaks-action` v3.0.0 y `markdownlint-cli2-action` v24.2.0.
- Las tablas de Markdown pasan a tener los pipes espaciados de forma
  consistente, para cumplir `MD060`, la regla nueva de markdownlint 0.41.
- Apartado nuevo con lo que incluye el alquiler (casco, portaequipajes, luces
  LED recargables y candado de contraseña) y lo único que hubo que llevar de
  casa: pulpos y soporte de móvil. Se corrige que llevaran alforjas: iban con
  la mochila atada al portaequipajes.
- Los importes de alojamiento se aclaran: casi todas las noches fueron **dos
  habitaciones dobles**, no una triple, así que los precios por noche son de
  las dos juntas.
- El apartado de navegación del día 3 recupera el motivo legal, ya verificado
  y fechado: Corea aprobó la exportación cartográfica en febrero de 2026 pero
  Google Maps seguía sin navegación durante el viaje.
- El tercer túnel de la DMZ recupera sus cifras, ya verificadas: octubre de
  1978, 44 km de Seúl, 1.635 m y sección de 2 × 2 m.
- Las entradas diarias se numeran por **día de viaje** (01-24), no por etapa
  en bici: la primera jornada sobre la bici pasa de `dia-01` a `dia-08`, que
  es el día del viaje que le corresponde. Evita la colisión de numeración con
  los días de Seúl previos.
- La devolución de las bicis deja de contarse como un sobresalto: el taller
  avisa al alquilar de que el pago es en efectivo, y así se llevó preparado.
- `blog.RQ001` admite ahora entradas **temáticas** (`AAAA-MM-DD-<titulo>.md`)
  además de las diarias; su test distingue los dos patrones.
- El coste del pasaporte del ciclista en la entrada del día 1 pasa de «unos
  4.000 wones» a la cifra exacta del recibo.

- **El cocinero de la carne era del día 12, no del día 15.** Y la historia es
  mejor de lo que se habia contado, porque está escrita: hay captura de la
  traducción que nos pasó por el móvil, y se cita entera. El corte que regaló
  era **안창살 (anchangsal)**, que él presenta como el más caro de Corea, y lo
  que recordaba de España era **carne madurada** en un restaurante cerca del
  aeropuerto de Valencia. El asador de Gumi, en 원평동, tiene cámaras de
  maduración a la vista. Se retira del día 15 la versión equivocada.
- **El té de Mixue era del día 18, no del día 3.** «El día de la llegada» era
  la llegada a Busan, no a Corea. La foto lo fija: 14:45, al lado del Angel
  Hotel, un **흑당밀크티** tamaño L con perlas, trece minutos después de la
  foto donde se lee el rótulo del hotel.
- **El día 21 no fue un «día tonto»**: fue **el día de las tiendas**, dedicado
  a Daiso, Olive Young y la cosmética coreana. Reescrito y renombrado — las
  nueve fotos del día, el mínimo del viaje, se explican porque estuvieron
  dentro de las tiendas. Se incorpora el detalle logístico: a la ida solo
  mochila, a la vuelta una maleta de Daiso de 10.000 wones para traer las
  compras.

- **Los seis enlaces internos entre entradas estaban rotos.** `{% raw %}{% post_url %}{% endraw %}`
  devuelve la URL sin el `baseurl`, y en un sitio de proyecto eso da un 404.
  Ahora todos llevan `{{ site.baseurl }}` delante.
- `blog.RQ006` comprueba que todo `post_url` lleve el `baseurl`, y el gate de
  construcción revisa el HTML generado en busca de enlaces internos sin él.
  Ninguno de los dos existía, por eso los seis enlaces pasaron los cinco
  gates y se publicaron rotos.

## [0.1.0] - 2026-10-19

### Added

- Estructura del sitio en Jekyll para GitHub Pages, indexable (sitemap, SEO
  tags y RSS).
- Primera entrada del diario: día 1 en bici, de Seúl al kilómetro 0.
- Seis requisitos en `requirements/` con su test correspondiente en `tests/`,
  con trazabilidad 1:1 por nombre de fichero.
- Pipeline de CI con tres gates: escaneo de secretos, linting de Markdown y
  batería de tests. Acciones pineadas al SHA.
- Guardarraíl local `.pre-commit-config.yaml` en forma `repo: local`.
