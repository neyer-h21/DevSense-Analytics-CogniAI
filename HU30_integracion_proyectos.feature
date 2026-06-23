Feature: HU30 - Manejo Seguro de Timeouts Externos
  Como líder técnico
  Quiero vincular el sistema con nuestra plataforma externa de gestión de proyectos
  Para reflejar automáticamente el bloqueo de tareas

  Scenario: Interrupción de conexión por tiempo de espera excedido
    Given que el líder técnico ingresa una URL base que se encuentra inactiva o caída
    When hace clic en "Conectar y Validar" y transcurren exactamente 5 segundos sin respuesta de la plataforma externa
    Then el sistema detiene la animación de carga del botón para no bloquear el hilo de ejecución
    And muestra una alerta roja en pantalla indicando "Error: Tiempo de respuesta agotado (Timeout). Verifique la URL ingresada"