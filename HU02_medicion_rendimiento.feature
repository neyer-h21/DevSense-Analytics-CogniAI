Feature: HU02 - Control de Consumo de Recursos del IDE
  Como desarrollador
  Quiero que el sistema mida mi ritmo natural de escritura en segundo plano
  Para cuantificar mi desgaste sin afectar el rendimiento de mi computadora

  Scenario: Apagado automático preventivo por sobrecarga de la PC
    Given que el desarrollador está compilando un proyecto pesado que satura el computador
    When el uso de CPU exclusivo de la extensión sobrepasa el umbral del 2.0% por más de 5 segundos seguidos
    Then el interruptor de la configuración se mueve automáticamente a la posición de apagado
    And se despliega una notificación emergente nativa con el mensaje "Monitoreo de teclado suspendido preventivamente por alta carga de CPU"