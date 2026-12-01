Feature: Detección de retiro no registrado de productos (US10)
  Como administrador de operaciones
  Quiero que el carrito alerte si se retira mercancía sin pasar por la devolución
  Para evitar manipulaciones indebidas en los pasillos

  Background:
    Given un carrito inteligente nuevo conectado a la tienda
    And el carrito reporta los siguientes tags RFID:
      | tag            | cantidad |
      | 04414793C92A81 | 1        |
      | 044D4593C92A81 | 2        |
    And la celda de carga reporta un peso estable de 1330 g

  Scenario: Disminución de peso sin lectura de baja
    When la celda de carga reporta un peso estable de 1180 g
    Then el carrito queda en estado "DISCREPANCY"
    And la consola muestra una alerta "WEIGHT" abierta para el carrito
    And el historial del carrito registra un evento "WEIGHT"

  Scenario: El retiro registrado por RFID no genera alerta
    When el carrito reporta los siguientes tags RFID:
      | tag            | cantidad |
      | 04414793C92A81 | 1        |
      | 044D4593C92A81 | 1        |
    And la celda de carga reporta un peso estable de 1180 g
    Then el carrito queda en estado "IN_SESSION"
    And no hay una alerta "WEIGHT" abierta para el carrito
