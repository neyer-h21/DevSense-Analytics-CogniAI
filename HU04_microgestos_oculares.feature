Feature: HU04 - Captura de Frecuencia de Parpadeo (Módulo Vision)
  Como desarrollador
  Quiero que el sistema analice mis microgestos oculares
  Para detectar indicios físicos tempranos de somnolencia visual de forma pasiva

  Scenario: Permisos otorgados y captura activa (Camino Feliz)
    Given que el desarrollador hace clic en el interruptor de "Habilitar Sensor Visual" por primera vez
    When el sistema operativo muestra la ventana emergente nativa y el desarrollador selecciona "Permitir acceso a la cámara"
    Then el interruptor cambia a color verde
    And la etiqueta de estado muestra "Rostro detectado"
    And el indicador de cámara en la barra inferior se enciende

  Scenario: Permisos de cámara denegados (Camino de Error)
    Given que el desarrollador intenta activar el sensor visual
    When el sistema operativo solicita acceso a la cámara web y el desarrollador selecciona "Bloquear/Denegar"
    Then el interruptor retorna a su posición de apagado
    And la etiqueta de estado muestra "Permisos denegados por el sistema" en color rojo
    And la cámara física no se enciende

  Scenario: Detección de microsueño prolongado (Camino Alternativo)
    Given que el sensor visual está activo y la etiqueta dice "Rostro detectado"
    When el desarrollador cierra los ojos por más de 1.5 segundos
    Then la interfaz de la extensión muestra inmediatamente un badge de alerta de color rojo que indica "Microsueño detectado"
    And el contador de anomalías incrementa en una unidad