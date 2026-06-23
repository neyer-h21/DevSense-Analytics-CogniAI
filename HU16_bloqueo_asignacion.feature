Feature: HU16 - Bloqueo Proactivo de Asignación de Tareas
  Como líder técnico
  Quiero que el sistema me impida asignar tareas a personal fatigado
  Para mitigar el riesgo de inyectar vulnerabilidades en el código del proyecto

  Scenario: Bloqueo exitoso del botón principal (Camino Feliz)
    Given que el líder técnico selecciona a un desarrollador cuyo estado cognitivo es "Fatiga Crítica" (Rojo)
    When abre el panel lateral para asignarle un nuevo ticket de desarrollo
    Then el botón primario "Asignar Tarea" se muestra en color gris apagado
    And el botón no responde a clics
    And al pasar el mouse por encima despliega un Tooltip indicando "Bloqueado: Desarrollador en estado de fatiga crítica"

  Scenario: Validación del mínimo de caracteres en la justificación (Camino de Error)
    Given que el líder técnico ha hecho clic en el enlace "Forzar Asignación" y el modal de excepción está abierto
    When ingresa el texto "Urgente" (7 caracteres) en el campo de justificación
    Then el borde del campo de texto se vuelve rojo
    And el contador inferior marca "7/20 min"
    And el botón "Confirmar Excepción" se mantiene completamente inactivo