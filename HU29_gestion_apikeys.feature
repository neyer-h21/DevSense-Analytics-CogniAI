Feature: HU29 - Ofuscación Permanente de Credenciales
  Como líder técnico
  Quiero generar credenciales de seguridad
  Para permitir que sistemas internos extraigan métricas de forma programática

  Scenario: Ocultamiento permanente de la clave generada
    Given que el líder técnico generó exitosamente una API Key y cerró el modal de revelación única
    When visualiza la tabla principal de "Lista de Credenciales"
    Then la fila correspondiente muestra la clave ofuscada con asteriscos seguidos de los últimos 4 caracteres
    And no existe ningún botón o enlace en la interfaz que permita revelar el resto del texto original