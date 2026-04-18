# Notas y Reglas del Proyecto
- **Arquitectura:** Clean Architecture (Data, Domain, Presentation).
- **Estilo:** Código limpio, nombres de funciones descriptivos, manejo de errores robusto.
- **Checklist:**
  - [x] Validar tipos de datos del JSON (Double vs Int).
  - [x] Manejar estados de carga y error en la UI.
  - [x] Formatear moneda (USD) y fechas correctamente.

## Estrategia de IA (Fase 5):
- **Vectores de Datos para Agentes:**
  - `prices`: Series temporales de 168h para detección de patrones.
  - `market_cap`: Contexto de liquidez para filtrado de señales.
- **Funcionalidades Sugeridas:**
  - Análisis de Soporte/Resistencia automático.
  - Generación de resumen técnico en lenguaje natural (NLG).
  - Cálculo de correlación entre activos.
