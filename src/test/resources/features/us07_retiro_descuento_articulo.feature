Feature: Retiro y descuento de artículo de la canasta (US07)
  Como comprador moderno
  Quiero retirar un artículo del carrito y que el total se descuente solo
  Para prescindir de los productos que decido no llevar

  Background:
    Given un carrito inteligente nuevo conectado a la tienda
    And el carrito reporta los siguientes tags RFID:
      | tag            | cantidad |
      | 04414793C92A81 | 1        |
      | 044D4593C92A81 | 2        |

  Scenario: Retiro de producto validado
    When el carrito reporta los siguientes tags RFID:
      | tag            | cantidad |
      | 04414793C92A81 | 1        |
      | 044D4593C92A81 | 1        |
    And la celda de carga reporta un peso estable de 1180 g
    Then el carrito tiene 2 productos y un total de S/ 7.30
    And el carrito queda en estado "IN_SESSION"
    And no hay una alerta "WEIGHT" abierta para el carrito

  Scenario: El comprador ve el total descontado en la app
    Given un comprador registrado en la app
    And el comprador vincula el carrito escaneando su QR
    When el carrito reporta los siguientes tags RFID:
      | tag            | cantidad |
      | 044D4593C92A81 | 2        |
    And el comprador consulta su carrito
    Then la app muestra 2 productos y un total de S/ 5.00

  Scenario: El historial del carrito registra el retiro
    When el carrito reporta los siguientes tags RFID:
      | tag            | cantidad |
      | 04414793C92A81 | 1        |
    Then el carrito tiene 1 productos y un total de S/ 4.80
    And el historial del carrito registra un evento "ITEM"
