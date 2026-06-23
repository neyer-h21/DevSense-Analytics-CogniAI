Feature: HU05 - Transparencia de Datos Biométricos
  Como desarrollador
  Quiero que mis datos biométricos se analicen de forma privada sin salir de mi equipo
  Para garantizar que mi privacidad esté protegida

  Scenario: Transparencia de datos de red enviados a la nube
    Given que el desarrollador duda sobre la privacidad de la biometría analizada por el agente local
    When hace clic en el botón "Ver Registros de Red" para inspeccionar la salida de datos
    Then se despliega una ventana modal mostrando el historial JSON saliente
    And se evidencia visualmente que los únicos valores presentes son números enteros referidos a fatiga
    And no existen rastros de texto, código fuente o archivos multimedia en el payload