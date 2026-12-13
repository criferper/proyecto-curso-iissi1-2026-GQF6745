# ALQUILERES VECA

## Miembros del grupo L7-Grupo 7-Grupo 4 

1. Cruz España, Victoria
2. Gómez Núñez, Elena
3. Fernández de Villavicencio Periáñez, Cristina
4. Pérez Calvo, Ángeles

## 1. Introducción al problema

En la actualidad, los dispositivos electrónicos se han vuelto un imprescindible en nuestra vida. Donde más repercute es en el ámbito académico y en los primeros años de vida laboral. Existe una gran variedad de dispositivos con características muy diversas entre ellos. Ordenadores portátiles, tablets, teléfonos móviles, etc, y cada uno tiene su función, estudiar, programar, asistir a clases online o desarrollar tareas laborales. Sin embargo, estas necesidades no siempre son permanentes. Muchas veces nuestros propios dispositivos no pueden realizar las tareas que necesitamos, ante la necesidad de proyectos temporales más complejos que no solemos realizar habitualmente.

Esta necesidad temporal de disponer de determinados dispositivos es habitualmente un problema. La única solución es adquirir un recurso tecnológico nuevo para cubrir una necesidad temporal. Aparte de este desembolso económico, damos lugar al abandono de dispositivos a los que podríamos prolongar su vida útil. Todo esto origina una gran cantidad de residuos tecnológicos. Por lo que debemos buscar formas de consumo más responsables, sostenibles y orientadas a extender su periodo de uso.

Como respuesta a esta situación, proponemos una plataforma de alquiler temporal de aparatos electrónicos reacondicionados, ofreciendo una alternativa más económica, flexible y sostenible a la compra tradicional. Cada usuario podrá acceder al hardware que necesite, durante el periodo de tiempo necesario. De este modo, un mismo dispositivo será reutilizado por diferentes personas reduciendo su sustitución innecesaria.

Los principales destinatarios de este servicio serán estudiantes de Formación Profesional, estudiantes universitarios y jóvenes que se encuentren en el principio de su etapa laboral y que tengan este problema. No obstante, la plataforma cubre otras muchas necesidades, como cuando falla tu ordenador y necesitas sustituirlo inmediatamente. El sistema también será utilizado por el personal de la empresa, los encargados del catálogo de equipos, su disponibilidad, tramitar los alquileres y devoluciones...

Con este proyecto ofrecemos una solución que proporcione accesibilidad, flexibilidad y sostenibilidad, dando la oportunidad a distintos usuarios de poder acceder a tecnologías sin tener que comprar nuevos equipos electrónicos. También buscamos aportar un modelo de consumo más responsable con la reutilización de estos dispositivos, dando lugar a una economía circular. De esta forma, la plataforma no solo quiere responder a la necesidad económica, sino también contribuir a disminuir el impacto ambiental asociado al mundo de la tecnología.

## 2. Glosario de términos

- Ciclo de reutilización: número de veces que un dispositivo ha sido alquilado y reutilizado, alargando su vida útil.
- Consumo responsable: forma de consumir la cual busca reducir el impacto ambiental siempre satisfaciendo nuestras necesidades pero evitando acciones innecesarias.
- Economía circular: modelo económico el cual apuesta por la reutilización, reparación y reacondicionamiento de los dispositivos para poder alargar su vida útil.
- Vida útil: periodo en el cual un dispositivo puede seguir utilizándose.

## 3. Visión general del sistema

### 3.1. Requisitos generales

**R.G.01. Consultar el catálogo de dispositivos**

**Como** cliente,

**quiero** consultar los dispositivos electrónicos ofrecidos por la plataforma,

**para** conocer sus características y disponibilidad y encontrar el dispositivo que mejor se adapte a mis necesidades.

**R.G.02. Gestionar los dispositivos**

**Como** administrador de la plataforma,

**quiero** gestionar los dispositivos registrados en el sistema,

**para** mantener actualizado el catálogo de equipos ofrecidos por la plataforma.

**R.G.03. Gestionar los alquileres y devoluciones**

**Como** administrador de la plataforma,

**quiero** gestionar los alquileres y devoluciones de los dispositivos,

**para** controlar qué dispositivos se encuentran alquilados, sus periodos de alquiler y su posterior devolución.

**R.G.04. Gestionar el mantenimiento de los dispositivos**

**Como** técnico de reacondicionamiento,

**quiero** gestionar el mantenimiento y seguimiento de los dispositivos,

**para** controlar sus incidencias, reacondicionamientos y estados tras su utilización.

### 3.2. Usuarios del sistema

Podemos encontrar tres tipos de usuarios: cliente, técnico de reacondicionamiento y administrador de la plataforma.

CLIENTE: Persona que consulta el catálogo y utiliza los servicios.

TÉCNICO DE REACONDICIONAMIENTO: Empleado encargado de revisar, reacondicionar y reparar los dispositivos.

ADMINISTRADOR DE LA PLATAFORMA: Empleado encargado de gestionar la información y actualizarla

## 4. Catálogo de requisitos

### 4.1. Requisitos funcionales

### R.F.01. Dispositivos disponibles

**Como** cliente

**quiero** consultar el listado de dispositivos disponibles aplicando filtros de categoría y marca

**para** encontrar un dispositivo que se adapte a mis necesidades.

**Prueba de aceptación**
- Se debe comprobar que el cliente pueda **consultar** los dispositivos disponibles para el alquiler.
- Se debe comprobar que el sistema muestre un **listado** con los dispositivos disponibles.
- Se debe comprobar que el cliente pueda **filtrar** los dispositivos por categoría y marca.
- Se debe comprobar que los dispositivos alquilados, en mantenimiento o dados de baja no aparezcan en el **listado** de dispositivos disponibles.
- Se debe comprobar que al realizar el **limpiado** de los filtros aplicados, vuelvan a mostrarse todos los recursos tecnológicos disponibles.
- Se debe comprobar que, si ningún dispositivo cumple los filtros seleccionados el sistema muestre un **listado** vacío e informe de que no existen resultados.

### R.F.02. Historial de alquileres de un dispositivo

**Como** técnico de reacondicionamiento

**quiero** consultar el historial de alquileres de un dispositivo concreto

**para** conocer su trayectoria de uso previa y evaluar su estado de desgaste antes de volver a estar disponible en la plataforma de alquiler.

**Prueba de aceptación**

- Se debe comprobar que el técnico pueda realizar la **consulta** del historial de alquileres de un dispositivo concreto.
- Se debe comprobar que el sistema muestre un **listado** de los alquileres realizados anteriormente con dichos dispositivos ordenado cronológicamente.
- Se debe comprobar que, mediante la **consulta** del historial pueda conocerse la condición en la que fue devuelto el recurso electrónico en cada alquiler finalizado.
- Se debe comprobar que si el dispositivo nunca ha sido alquilado, el sistema muestre un **listado** vacío e informe de que no existen alquileres anteriores.
- Si se utilizan criterios para localizar un dispositivo, se debe comprobar que su **limpiado** permite realizar una nueva búsqueda.

### R.F.03. Información de un dispositivo

**Como** cliente

**quiero** consultar los detalles de un dispositivo concreto, incluyendo sus características, precio y disponibilidad,

**para** ver si se ajusta a mis necesidades.

**Prueba de aceptación**
- Se debe comprobar que el cliente pueda realizar la **consulta** del dispositivo seleccionado, y que durante esta se muestren las características correspondientes al modelo del dispositivo.
- Se debe comprobar que durante la **consulta** se muestre el precio del alquiler correspondiente.
- Se debe comprobar que durante la **consulta** se indique si el dispositivo se encuentre disponible para alquiler.
- Se debe comprobar que, cuando una característica opcional no tenga información registrada, la **consulta** pueda realizarse correctamente mostrando dicha información como no especificada.
- Se debe comprobar que un dispositivo dado de **baja** no aparezca como disponible para el alquiler.

### R.F.04. Alquiler activo de un cliente

**Como** administrador de la plataforma

**quiero** saber el alquiler activo de un cliente concreto,

**para** poder informarle lo antes posible sobre el estado de los equipos actuales o resolverle cualquier duda sobre sus alquileres en curso. 

**Prueba de aceptación**
- Se debe comprobar que el administrador pueda realizar la **consulta** de un alquiler activo de un cliente registrado.
- Se debe comprobar que en la **consulta** se muestre el dispositivo alquilado y la información necesaria para realizar el seguimiento del alquiler.
- Se debe comprobar que el alquiler mostrado en la **consulta** corresponde al cliente seleccionado.
- Se debe comprobar que, si se intenta realizar la **consulta** de un cliente no registrado, el sistema informa de que el cliente no existe.
- Si existen criterios de búsqueda del cliente se debe comprobar que su **limpiado** permita realizar una nueva consulta.

### R.F.05. Incidencias abiertas

**Como** técnico de reacondicionamiento

**quiero** saber el listado de incidencias abiertas de los diferentes dispositivos

**para** solucionarlas lo antes posible y evitar que afecten a alquileres futuros.

**Prueba de aceptación**
- Se debe comprobar que el técnico pueda realizar la **consulta** de incidencias que se encuentran abiertas.
- Se debe comprobar que el sistema muestre un **listado** de las incidencias abiertas y el dispositivo al que corresponde cada uno.
- Se debe comprobar que el técnico pueda **filtrar** el listado para consultar las incidencias abiertas de un dispositivo concreto.
- Se debe comprobar que, si se intenta realizar la **consulta** de un dispositivo que no existe, el sistema informe de que no se encuentra registrado.
- Se debe comprobar que, si no existen incidencias abiertas, el sistema muestre un **listado** vacío e informe de dicha situación.
- Se debe comprobar que, al realizar el **limpiado** de los filtros utilizados, vuelvan a mostrarse todas las incidencias abiertas.

### R.F.06. Alquileres próximos a vencer

**Como** administrador de la plataforma

**quiero** saber el listado de alquileres que se encuentran próximos a vencer 

**para** ponerme en contacto con los clientes y gestionar la renovación o recogida de los dispositivos antes de que finalice el contrato

**Pruebas de aceptación**
- Se debe comprobar que el administrador pueda realizar la **consulta** de los alquileres cuya fecha prevista de finalización se encuentre próxima.
- Se debe comprobar que el sistema muestre un **listado** de los alquileres próximos a vencer junto con el cliente y dispositivos correspondientes.
- Se debe comprobar que el administrador pueda **filtrar** el listado mediante un intervalo de fechas.
- Se debe comprobar que el sistema impida realizar la **consulta** cuando el rango de fechas no sea válido.
- Se debe comprobar que, si ningún alquiler finaliza dentro del periodo seleccionado, el sistema muestra un **listado** vacío.
- Se debe comprobar que, al realizar el **limpiado** del intervalo o de los filtros utilizados, la consulta vuelva a su estado inicial.

### R.F.07. Dispositivos con mayor reutilización

**Como** técnico de reacondicionamiento

**quiero** consultar el listado de dispositivos con mayor ciclo de reutilización

**para** identificar el desgaste material y planificar su renovación o mantenimiento.

**Pruebas de aceptación**
- Se debe comprobar que el técnico pueda realizar la **consulta** del número de alquileres realizados por cada dispositivo.
- Se debe comprobar que el sistema muestre un **listado** de dispositivos ordenados de mayor a menor según su número de alquileres.
- Se debe comprobar que el técnico pueda **filtrar** el listado por categoría de dispositivo.
- Se debe comprobar que, si ningún dispositivo cumple los criterios seleccionados, el sistema muestre un **listado** vacío e informe de que no existen resultados.
- Se debe comprobar que, al realizar el **limpiado** de los filtros aplicados, vuelva a mostrarse el listado completo.

### R.F.08. Gestionar dispositivos

**Como** administrador de la plataforma,

**quiero** dar de alta, consultar, modificar y dar de baja dispositivos 

**para** mantener actualizado el catálogo de equipos disponibles en la plataforma.

**Pruebas de aceptación**
- Se debe comprobar que el administrador pueda realizar el **alta** de un nuevo dispositivo introduciendo sus datos obligatorios.
- Se debe comprobar que el administrador pueda realizar la **consulta** de un dispositivo registrado.
- Se debe comprobar que el sistema permita obtener un **listado** de los dispositivos registrados.
- Se debe comprobar que el administrador pueda realizar la **modificación** de los datos permitidos de un dispositivo.
- Se debe comprobar que el administrador pueda realizar la **baja** de un dispositivo cuando corresponda, y que una vez dado de baja deje de aparecer en el listado de dispositivos disponibles para alquiler.
- Si se utilizan criterios de búsqueda se debe comprobar que el **limpiado** de los filtros permita volver a visualizar todos los recursos tecnológicos.

### R.F.09. Gestionar alquileres

**Como** administrador de la plataforma,

**quiero** registrar, consultar y actualizar los alquileres de los dispositivos

**para** controlar que dispositivos se encuentran alquilados y durante que periodo.

**Pruebas de aceptación**
- Se debe comprobar que el administrador pueda realizar el **registro** de un nuevo alquiler indicando el cliente, el dispositivo y el periodo correspondiente.
- Se debe comprobar que el administrador pueda realizar la **consulta** de un alquiler registrado.
- Se debe comprobar que el sistema permita obtener un **listado** de los alquileres registrados.
- Se debe comprobar que el administrador pueda realizar la **modificación** de los datos permitidos de un alquiler.
- Se debe comprobar que no pueda realizarse el **registro** de un alquiler para un dispositivo que no se encuentra disponible.
- Se debe comprobar que no pueda realizarse el **registro** de un nuevo alquiler para un cliente que ya tenga un alquiler activo.
- Si existen filtros de búsqueda, se debe comprobar que su **limpiado** permita volver a visualizar todos los alquileres.
- Se debe comprobar que no pueda realizarse el registro de un nuevo alquiler cuando el cliente ya haya realizado tres alquileres en un mismo año natural, según la R.N.05.

### R.F.10. Gestionar devoluciones

**Como** administrador de la plataforma,

**quiero** registrar, consultar y actualizar las devoluciones de los dispositivos alquilados,

**para** controlar la finalización de los alquileres y el estado en el que se devuelven los dispositivos.

**Pruebas de aceptación**
- Se debe comprobar que el administrador pueda realizar el **registro** de una devolución asociada a un alquiler existente.
- Se debe comprobar que pueda realizar la **consulta** de una devolución registrada.
- Se debe comprobar que el sistema permita obtener un **listado** de las devoluciones realizadas.
- Se debe comprobar que el administrador pueda realizar la **modificación** de los datos permitidos de una devolución.
- Se debe comprobar que no pueda realizarse el **registro** de una segunda devolución para un alquiler que ya tenga una devolución asociada.
- Se debe comprobar que, al realizar el **registro** de la devolución, el alquiler correspondiente quede identificado como finalizado.
- Si existen filtros de búsqueda, se debe comprobar que su **limpiado** permita volver a mostrar todas las devoluciones.

### R.F.11. Gestionar incidencias

**Como** técnico de reacondicionamiento,

**quiero** registrar, consultar, modificar y cerrar las incidencias de los dispositivos,

**para** controlar los problemas detectados y realizar su seguimiento hasta que sean solucionados.

**Pruebas de aceptación**
- Se debe comprobar que el técnico pueda realizar el **registro** de una nueva incidencia asociada a un dispositivo.
- Se debe comprobar que el sistema permita obtener un **listado** de las incidencias.
- Se debe comprobar que el técnico pueda realizar la **consulta** de una incidencia registrada.
- Se debe comprobar que el técnico pueda realizar la **modificación** de la información de una incidencia mientras permanezca abierta.
- Se debe comprobar que el técnico pueda realizar el **cierre** de una incidencia cuando el problema haya sido solucionado.
- Se debe comprobar que una incidencia tras su **cierre** deje de aparecer en el listado de incidencias abiertas.
- Si se utilizan criterios de búsqueda, se debe comprobar que el **limpiado** de los filtros permita volver a visualizar todas las incidencias correspondientes.
- Se debe comprobar que al registrar una revisión o incidencia, esta quede asociada al dispositivo y, si se produjo durante un alquiler, a dicho alquiler.

### R.F.12. Gestionar reacondicionamientos

**Como** técnico de reacondicionamiento,

**quiero** registrar, consultar y actualizar los reacondicionamientos realizados sobre los dispositivos,

**para** mantener un historial de las intervenciones realizadas y conocer el estado de cada equipo.

**Pruebas de aceptación**

- Se debe comprobar que el técnico pueda realizar el **registro** de un reacondicionamiento asociado a un dispositivo.
- Se debe comprobar que pueda realizar la **consulta** de un reacondicionamiento registrado.
- Se debe comprobar que el sistema permita obtener un **listado** de los reacondicionamientos realizados.
- Se debe comprobar que el técnico pueda realizar la **modificación** de los datos permitidos de un reacondicionamiento.
- Se debe comprobar que cada reacondicionamiento quede asociado al dispositivo sobre el que se ha realizado.
- Se debe comprobar que mediante la **consulta** pueda conocerse el estado resultante del dispositivo después del reacondicionamiento.
- Si existen criterios de búsqueda, se debe comprobar que su **limpiado** permita volver a mostrar todos los reacondicionamientos.

### 4.1.1. Requisitos de información

#### R.I.01. Información de usuarios

**Como** administrador de la plataforma,

**quiero** disponer de la información de los usuarios registrados. Esta información incluye su identificador, nombre, apellidos, correo electrónico, contraseña, teléfono, tipo de usuario y en el caso de los clientes, deuda

**para** poder conocer a las personas que participan en las operaciones de la plataforma.

**Prueba de aceptación**
- Se debe comprobar que cada usuario tenga un identificador único.
- Se debe comprobar que se almacenen su nombre, apellidos, correo electrónico, contraseña, teléfono, tipo de usuario y deuda (clientes).
- Se debe comprobar que un usuario pueda estar identificado como cliente, administrador o técnico de reacondicionamiento.
- Se debe comprobar que la información de un usuario registrado pueda consultarse posteriormente.

#### R.I.02. Información de modelos de dispositivos

**Como** administrador de la plataforma,

**quiero** almacenar la información correspondiente a los modelos de dispositivos disponibles en el catálogo, incluyendo su identificador, marca, modelo, categoría, descripción y características principales, 

**para** disponer de la información necesaria para describir los equipos ofrecidos por la plataforma .

**Prueba de aceptación**
- Se debe comprobar que cada modelo tenga un identificador único.
- Se debe comprobar que se almacenen la marca, nombre del modelo, categoría, descripción y características correspondientes.
- Se debe comprobar que la información del modelo pueda mostrarse cuando se consulta un dispositivo.
- Se debe comprobar que varios dispositivos puedan pertenecer al mismo modelo.

#### R.I.03. Información de dispositivos

**Como** administrador de la plataforma,

**quiero** almacenar la información sobre el identificador, estado y condición de cada dispositivo

**para** controlar individualmente cada unidad física ofrecida por la plataforma.

**Prueba de aceptación**
- Se debe comprobar que cada dispositivo tenga un identificador único.
- Se debe comprobar que cada dispositivo esté asociado a un modelo existente.
- Se debe comprobar que se almacenen su condición y su estado.
- Se debe comprobar que el estado permita conocer si el dispositivo se encuentra disponible, alquilado, en mantenimiento o dado de baja.
- Se debe comprobar que la información almacenada permita determinar si el dispositivo puede aparecer entre los dispositivos disponibles.

#### R.I.04. Información de tarifas

**Como** administrador de la plataforma,

**quiero** tener la información de las tarifas de cada dispositivo electrónico, incluyendo el identificador, modelo, periodo de alquiler y precio

**para** conocer el coste de alquiler correspondiente a cada uno.

**Prueba de aceptación**
- Se debe comprobar que cada tarifa tenga un identificador único.
- Se debe comprobar que se almacene el periodo de alquiler correspondiente.
- Se debe comprobar que se almacena el precio de la tarifa.
- Se debe comprobar que pueda determinarse qué tarifa corresponde al dispositivo y periodo seleccionados.

#### R.I.05. Información de alquileres

**Como** administrador de la plataforma,

**quiero** almacenar la información correspondiente a los alquileres que incluya su identificador, cliente, dispositivo, fecha de inicio, fecha prevista de finalización, fecha de finalización real, tarifa aplicada, precio, fecha de pago y estado del alquiler.

**para** poder hacer un seguimiento de los alquileres gestionados por la plataforma.

**Prueba de aceptación**
- Se debe comprobar que cada alquiler tenga un identificador único.
- Se debe comprobar que cada alquiler esté asociado a un cliente registrado.
- Se debe comprobar que cada alquiler esté asociado a un dispositivo registrado.
- Se debe comprobar que se almacenen la fecha de inicio y la fecha prevista de finalización.
- Se debe comprobar que se almacenen la tarifa y el precio aplicados.
- Se debe comprobar que pueda conocerse si el alquiler se encuentra activo o finalizado.
- Se debe comprobar que la información almacenada permita consultar los alquileres próximos a vencer.
- Se debe comprobar que la información almacenada permita conocer el número de alquileres realizados por un cliente en un mismo año natural.
- Se debe comprobar que la fecha de finalización real se registre al registrarse la devolución.

#### R.I.06. Información de devoluciones

**Como** administrador de la plataforma,

**quiero** conocer la información relacionada con la devolución de los dispositivos alquilados, incluyendo el identificador, alquiler asociado, la fecha de devolución y la condición en la que se entrega,

**para** mantener constancia de la finalización de los alquileres y actualizada la información de la plataforma.

**Prueba de aceptación**
- Se debe comprobar que cada devolución tenga un identificador único.
- Se debe comprobar que cada devolución esté asociada a un alquiler existente.
- Se debe comprobar que se almacene la fecha en la que se realizó la devolución.
- Se debe comprobar que se registre la condición del dispositivo al ser devuelto.
- Se debe comprobar que puedan almacenarse observaciones sobre la devolución.
- Se debe comprobar que la información de la devolución pueda consultarse posteriormente.

#### R.I.07. Información de reacondicionamientos

**Como** administrador de la plataforma,

**quiero** disponer de la información sobre los reacondicionamientos realizados a los dispositivos, incluyendo el identificador, el dispositivo afectado, fecha, problemas detectados, actualizaciones realizadas y estado resultante

**para** mantener un historial de las intervenciones realizadas sobre cada dispositivo.

**Prueba de aceptación**
- Se debe comprobar que cada reacondicionamiento tenga un identificador único.
- Se debe comprobar que esté asociado a un dispositivo existente.
- Se debe comprobar que se almacene la fecha de realización.
- Se debe comprobar que puedan almacenarse los problemas detectados y las actuaciones o reparaciones realizadas.
- Se debe comprobar que se registre el estado resultante del dispositivo.
- Se debe comprobar que puedan consultarse posteriormente los reacondicionamientos realizados sobre un dispositivo.

#### R.I.08. Información de incidencias

**Como** administrador de la plataforma,

**quiero** conocer la información sobre las incidencias detectadas en los aparatos tecnológicos, incluyendo el dispositivo afectado, la descripción del problema, fecha de apertura, fecha de cierre, estado y el alquiler durante el cual se produjo

**para** poder hacer un seguimiento de los problemas detectados en los dispositivos.

**Prueba de aceptación**
- Se debe comprobar que cada incidencia tenga un identificador único.
- Se debe comprobar que esté asociada a un dispositivo existente.
- Se debe comprobar que se almacenen la descripción y fecha de apertura de la incidencia.
- Se debe comprobar que la fecha de cierre se registre cuando la incidencia quede solucionada.
- Se debe comprobar que pueda conocerse si la incidencia o revisión permanece abierta o ya está cerrada.
- Se debe comprobar que, cuando la incidencia se produzca durante un alquiler, pueda quedar asociada al alquiler correspondiente.

### 4.1.2. Reglas de negocio

#### R.N.01. Ausencia de solapamiento entre alquileres

Un mismo dispositivo no puede estar asociado a dos alquileres en periodos que coincidan.

#### R.N.02. Límite de deuda

Un cliente no debe alquilar si debe más de 100 euros 

#### R.N.03. Límite de alquileres activos por cliente

Un cliente solo podrá realizar un alquiler activo al mismo tiempo.

#### R.N.04. Dispositivo con incidencia

No se puede alquilar un dispositivo que tiene una incidencia que no está cerrada.

#### R.N.05. Límite anual de alquileres por cliente

Un cliente no podrá realizar más de tres alquileres de dispositivos durante un mismo año natural.


### 4.2. Mapa de historias de usuario
| **Consultar catálogo** | **Alquileres y devoluciones** | **Mantenimiento e incidencias** | **Administración general** |
| --- | --- | --- | --- |
| **RF01.** Dispositivos disponibles | **RF04.** Alquiler activo de un cliente | **RF02.** Historial de alquileres de  un dispositivo | **RF08.** Gestión de dispositivos |
| **RF03.** Información de un dispositivo | **RF06.** Alquileres próximos a vencer | **RF05.** Incidencias abiertas | **RF09.** Gestionar alquileres |
|   | **RF10.** Gestionar devoluciones | **RF07.** Dispositivos con mayor reutilización |   |
|   |   | **RF11.** Gestionar incidencias |   |
|   |   | **RF12.** Gestionar reacondicionamientos |   |


### 4.3. Requisitos no funcionales 

**R.N.F.01. Usabilidad**

**Como** cliente 

**quiero** que la plataforma tenga una interfaz clara e intuitiva

**para** poder consultar los dispositivos, precios y disponibilidad de forma sencilla.

**R.N.F.02. Rendimiento**

**Como** cliente,

**quiero** que las consultas y listados habituales respondan en un tiempo máximo de 3 segundos en condiciones normales de funcionamiento,

**para** poder utilizar la plataforma de forma fluida.

**R.N.F.03. Seguridad** 

**Como** cliente,

**quiero** que el acceso a las funciones de la plataforma esté protegido según el tipo de usuario,

**para** evitar operaciones no autorizadas.

**R.N.F.04. Fiabilidad**

**Como** cliente,

**quiero** que la información registrada sobre dispositivos, alquileres, devoluciones, incidencias y reacondicionamientos se mantenga íntegra y consistente, 

**para** poder confiar en los datos almacenados.

**R.N.F.05. Compatibilidad**

**Como** usuario

**quiero** poder utilizar la plataforma desde distintos dispositivos y navegadores web actuales

**para** poder acceder al servicio independientemente del equipo utilizado.

-- fin entregable 1 --

## 5. Modelo conceptual

### 5.1. Diagramas de clases UML

![Modelo conceptual Alquileres VECA](foto_modelado.jpeg)

**Nota:** por simplificación del modelo conceptual, las entidades Tarifa y Reacondicionamiento (R.I.04, R.I.07, R.F.12 y el precio de R.F.03) forman parte de los requisitos del proyecto, pero no se incluyen en este diagrama de clases.

### 5.2. Escenarios de prueba

**Nota sobre la actualización de atributos**
- dispositivo.estado: Se actualiza automáticamente, pasa a enMantenimiento al abrirse una incidencia; a alquilado al activarse un alquiler; a disponible cuando se devuelve sin incidencias abiertas; baja cuando el administrador lo da de baja.
- alquiler.fechaFin: Se completa con la fechaDevolucion real del dispositivo, y el estado del alquiler pasa de activo a finalizado.

#### E1. Alquiler válido

**Descripción:** El cliente Oscar Casas Pérez, sin deudas (RN-02) ni alquileres activos (RN-03), y habiendo realizado 0 alquileres en el año 2026 (RN-05), solicita el alquiler de un portátil Lenovo, que el administrador registra, y sin incidencias (RN-04). Se crea el contrato alquiler1 del 01/11/2026 al 01/12/2026 por 120.00€, verificando que el equipo esté libre en esas fechas (RN-01). Al activarse el contrato, el estado del dispositivo cambia a alquilado.
**Diagrama de objetos UML**
```mermaid
classDiagram
    class oscar["oscar : cliente"]{
        nombre = Oscar
        apellidos = Casas Pérez
        email = oscar.casas@gmail.com
        deuda = 0.00
    }
    class dispositivo1["dispositivo1 : dispositivo"]{
        condicion = Excelente
        estado = activo
    }
    class alquiler1["alquiler1 : alquiler"]{
        fechaInicio = 2026-11-01
        fechaPrevistaFin = 2026-12-01
        precioAplicado = 120.00
        fechaFin = NULL
        fechaPago = 2026-11-01
        estado = alquilado
    }
    oscar --> alquiler1 : realiza
    dispositivo1 --> alquiler1 : es objeto de
```
**Reglas de negocio comprobadas:** RN-01, RN-02, RN-03, RN-04, RN-05 (satisfechas).

#### E2. Alquileres con fechas solapadas

**Descripción:** El dispositivo1 tiene el contrato alquiler1 en estado activo para el periodo 01-11-2026 al 01-12-2026. Se intenta registrar un segundo alquiler (alquiler2) sobre esa misma unidad física para el tramo del 15-11-2026 al 15-12-2026. El sistema detecta una superposición de fechas y bloquea la solicitud en aplicación de la regla RN-01. El objeto alquiler2 no llega a crearse.

**Diagrama de objetos UML**
```mermaid
classDiagram
    class dispositivo1["dispositivo1 : dispositivo"]{
        condición = Excelente
        estado = alquilado
        }
    class alquiler1["alquiler1 : alquiler"]{
        fechaInicio = 2026-11-01
        fechaPrevistaFin = 2026-12-01
        precioAplicado = 120.00
        fechaFin = NULL
        fechaPago = 2026-11-01
        estado = activo
    }
    dispositivo1 -->alquiler1 : es objeto de
```

**Resultado esperado:** Mensaje de error 'Transacción denegada: el dispositivo ya se encuentra alquilado en el periodo seleccionado.'

**Regla de negocio comprobada:** RN-01 (violada).

#### E3. Intento del alquiler con deuda superior a 100€ 

**Descripción:** La cliente Julia Menú Díaz solicita alquilar una tablet. Durante la verificación, el sistema comprueba que registra un saldo impagado de 140.00€ . Al superar el límite máximo de deuda de 100.00€, la plataforma rechaza la operación violando la regla RN-02. El contrato alquiler3 no se genera y el equipo se mantiene en estado disponible.

**Diagrama de objetos UML (Intento de registro)**
```mermaid
classDiagram
    class julia["julia : cliente"]{
        nombre = Julia
        apellidos = Menú Díaz
        email = juliamd@mail.com
        deuda = 140.00
    }
    class dispositivo2["dispositivo2 : dispositivo"]{
        condicion = Excelente
        estado = disponible
    }
```

**Mensaje esperado:** Mensaje de error "Solicitud rechazada: la cliente acumula una deuda mayor al límite de 100.00€."

**Regla de negocio comprobada:** RN-02 (violada).

#### E4. Intento de segundo alquiler simultáneo

**Descripción:** La cliente Irene Gómez Mayor mantiene actualmente el alquiler4 en estado activo asociado a una tablet Apple. Sin concluir dicho periodo, trata de realizar la reserva paralela de un ordenador portátil HP que se encuentra en estado disponible. El sistema rechaza la transacción en cumplimiento de la regla RN-03. El segundo objeto (alquiler5) no llega a crearse.

**Diagrama de objetos UML**
```mermaid
classDiagram
    class irene["irene : cliente"]{
        nombre = Irene
        apellidos = Gómez Mayor
        email = irenegoma@mail.com
    }
    class alquiler4["alquiler4 : alquiler"]{
        fechaInicio = 2026-11-01
        fechaPrevistaFin = 2026-11-30
        estado = activo
    }
    class dispositivo3["dispositivo3 : dispositivo"]{
        condicion = Bueno
        estado = disponible
    }
    irene --> alquiler4 : realiza
```

**Resultado esperado:** Mensaje de error "Operación no permitida: la clienta ya dispone de un alquiler activo en curso."

**Regla de negocio comprobada:** RN-03 (violada).

#### E5. Cuarto alquiler dentro del mismo año natural

**Descripción:** El cliente Mario Vaquerizo Caro ha completado tres alquileres previos (alquiler6, alquiler7, alquiler8) finalizados a lo largo del año 2026. El 20/11/2026 intenta tramitar un cuarto alquiler (alquiler9). El sistema contabiliza sus operaciones en el año natural y bloquea la reserva al violar la regla RN-05. El alquiler no llega a crearse.

**Diagrama de objetos UML**

```mermaid
classDiagram
    class mario ["mario : cliente"]{
        nombre = Mario
        apellidos = Vaquerizo Caro
        email = mvaquerizate@gmail.com
    }
    class alquiler6["alquiler6 : alquiler"]{
        fechaInicio = 2026-02-24
        estado = finalizado
    }
    class alquiler7["alquiler7 : alquiler"]{
        fechaInicio = 2026-05-18
        estado = finalizado
    }
    class alquiler8["alquiler8 : alquiler"]{
        fechaInicio = 2026-09-03
        estado = finalizado
    }

    mario --> alquiler6 : realiza
    mario --> alquiler7 : realiza
    mario --> alquiler8 : realiza
```

**Resultado esperado:** Error "Operación rechazada: se ha alcanzado el límite de 3 alquileres en el año natural 2026."

**Regla de negocio comprobada:**RN-05 (violada).

#### E6. Devolución con registro de incidencia técnica

**Descripción:** El cliente Jacobo Rico Muela entrega el equipo dispositivo4 (tablet iPad) al finalizar su contrato. Se registra la fecha real de la devolución (fechaFin = 2026-10-02) y el contrato alquiler10 conmuta a estado finalizado. En la inspección técnica de entrada se detecta una avería y se genera una incidencia incidencia1. Al existir una incidencia no resuelta, el estado del equipo pasa automáticamente a estado = enMantenimiento.

**Diagrama de objetos UML**
```mermaid
classDiagram
    class jacobo["jacobo : cliente"]{
        nombre = Jacobo
        apellidos = Rico Muela
        email = jricomuela@mail.com
    }
    class dispositivo4["dispositivo4 : dispositivo"]{
        condicion = En revisión
        estado = en_mantenimiento
    }
    class alquiler10["alquiler10 : alquiler"]{
        fechaInicio = 2026-10-02
        fechaPrevistaFin = 2026-11-02
        fechaFin = 2026-11-02
        estado = finalizado
    }
    class incidencia1["incidencia1 : incidencia"]{
        descripcionProblema = Puerto USB roto
        fechaApertura = 2026-11-02
        fechaCierre = NULL
        estado = abierta
    }
    jacobo --> alquiler10 : realiza
    dispositivo4 --> alquiler10 : es objeto de
    incidencia1 --> alquiler10 : ocurre en
    dispositivo4 --> incidencia1 : tiene  
```

**Regla de negocio comprobada:** RN-04 (satisfecha).
    


## 6. Matrices de trazabilidad

- Matriz de trazabilidad entre los elementos del modelo conceptual y los requisitos.

| | Usuario/Cliente/Administrador | realiza  | Restricción (cliente)  | Dispositivo  | es objeto de  | Restricción (dispositivo) | ModeloDispositivo | Alquiler | Devolución | Incidencia | tiene | ocurre en |
|:---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---|
| R.I.01  | X | | | | | | | | | | | |
| R.I.02  | | | | | | | X | | | | | | 
| R.I.03  | | | | X | | | X | | | | | |
| R.I.04  | | | | | | | X | X | | | | |
| R.I.05  | X | X | | X | X | | | X | | | | | 
| R.I.06  | | | | | | | | X | X | | | |
| R.I.07  | | | | X | | | | | | X | X | |
| R.I.08  | | | | X | | | | | | X | X | X |
| R.F.01  | | | | X | | X (`estado='disponible`) | X | | | | | |
| R.F.02  | | | | X | X | | | X | X | | | |
| R.F.03  | | | | X | X | X (`estado`) | X | X | | | | |
| R.F.04  | X | X | | X | X | | | X | | | | |
| R.F.05  | | | | X | | | | | | X | X | |
| R.F.06  | X | X | | X | X | | | X | | | | |
| R.F.07  | | | | X | X | | X | X | | | | |
| R.F.08  | | | | X | | | X | | | | | |
| R.F.09  | X | X | | X | X | | | X | | | | |
| R.F.10  | | | | X | | | | X | X | | | |
| R.F.11  | | | | X | | | | X | | X | X | X |
| R.F.12  | | | | X | | | | | | X | X | |
| R.N.01  | | | | X | X | X (`estado`) | | X | | | | |
| R.N.02  | X | X | X (`deuda <= 100€`)| | | | | X | | | | |
| R.N.03  | X | X | X (`máx 1 activo`) | | | | | X | | | | |
| R.N.04  | | | | X | | X (`estado = enMantenimiento`) | | | | X | X | |
| R.N.05  | X | X | X (`máx 3/año`) | | | | | X | | | | |

-- fin entregable 2 --

## 7. Modelo relacional en 3FN

- Relaciones obtenidas al aplicar la transformación del modelo conceptual.

### 7.1.  Justificación de la estrategia de transformación de jerarquías

- si se identificaron jerarquías en el MC.


### 8. Matriz de trazabilidad MC/SQL (opcional):

- Restricciones sobre el MC / Elementos del modelo tecnológico (SQL) (Triggers, checks, etc.)
- Incluir Reglas de negocio — Constraints/Triggers en las matrices de trazabilidad para el entregable 3

|       | EntidadX   | AsociaciónX  | RestricciónX  | Entidad2 ...   | 
|:-------|:-------|:-------|:-------|:-------|
| TABLA-1 |        |        |        |        |
| TABLA-2 |        |        |        |        |
| TABLA-3 |        |        |        |        |
| TABLA-4 |        |        |        |        |
| TRIG-1 |        |        |        |        |
| TRIG-2 | X      | X      |        | X      |
| TRIG-3 |        | X      |        | X      |
| TRIG-4 |        |        | X      |        |
| CONST-1 |        |        |        |        |
| CONST-2 | X      | X      |        | X      |
| CONST-3 |        | X      |        | X      |
| CONST-4 |        |        | X      |        |

Se consideran todo tipo de constraints declarativas (aquellas definidas durante el CREATE TABLE).
-- fin entregable 3 --

## Referencias


