Feature: Validación de peso en canasta contra catálogo (US09)
  Como administrador de operaciones
  Quiero que el carrito compare el peso medido con el peso del catálogo
  Para certificar que el producto ingresado es el que se registró

  Background:
    Given un carrito inteligente nuevo conectado a la tienda
    And el carrito reporta los siguientes tags RFID:
      | tag            | cantidad |
      | 04414793C92A81 | 1        |
      | 044D4593C92A81 | 2        |

  Scenario: Peso coincidente dentro de tolerancia
    When la celda de carga reporta un peso estable de 1340 g
    Then el carrito queda en estado "IN_SESSION"
    And no hay una alerta "WEIGHT" abierta para el carrito

  Scenario: Discrepancia por masa no identificada
    Given un comprador registrado en la app
    And el comprador vincula el carrito escaneando su QR
    When la celda de carga reporta un peso estable de 1530 g
    Then el carrito queda en estado "DISCREPANCY"
    And la consola muestra una alerta "WEIGHT" abierta para el carrito
    When el comprador paga con "YAPE"
    Then la respuesta tiene el código 409

  Scenario: El carrito vuelve a la normalidad cuando se retira la masa no identificada
    Given la celda de carga reporta un peso estable de 1530 g
    When la celda de carga reporta un peso estable de 1330 g
    Then el carrito queda en estado "IN_SESSION"
    And no hay una alerta "WEIGHT" abierta para el carrito
