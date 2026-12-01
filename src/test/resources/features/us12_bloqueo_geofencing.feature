Feature: Control perimetral y bloqueo por geofencing (US12)
  Como administrador de operaciones
  Quiero que el carrito se bloquee si cruza la salida sin pago autorizado
  Para impedir que una compra salga de la tienda sin pagar

  Background:
    Given un carrito inteligente nuevo conectado a la tienda
    And un comprador registrado en la app
    And el carrito reporta los siguientes tags RFID:
      | tag            | cantidad |
      | 04414793C92A81 | 1        |
      | 044D4593C92A81 | 2        |
    And el comprador vincula el carrito escaneando su QR

  Scenario: Intento de cruce perimetral sin pago
    When el carrito reporta el evento "GEOFENCE" en la zona "Salida"
    Then el carrito queda en estado "LOCKED"
    And la consola muestra una alerta "GEOFENCE" abierta para el carrito
    And el historial del carrito registra un evento "GEOFENCE"
    When el comprador paga con "YAPE"
    Then la respuesta tiene el código 409

  Scenario: Tránsito de salida autorizado
    Given el comprador paga con "YAPE"
    When el carrito reporta el evento "GEOFENCE" en la zona "Salida"
    Then el carrito queda en estado "PAID"
    And no hay una alerta "GEOFENCE" abierta para el carrito
    When el carrito reporta el evento "EXIT" en la zona "Salida"
    Then el carrito queda en estado "AVAILABLE"
    And el historial del carrito registra un evento "EXIT"
    When el administrador consulta las órdenes de compra del carrito
    Then la orden aparece con estado "PAID", 2 líneas de producto y un total de S/ 9.80
