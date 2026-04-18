# 🚀 CryptoVision Dashboard

**CryptoVision** es una plataforma de análisis financiero desarrollada en **Flutter Web** que transforma datos crudos de la API de CoinGecko en visualizaciones interactivas. Este proyecto está diseñado como un puente entre el análisis de datos tradicional y la implementación futura de Agentes de IA.

---

## 📸 Vista Previa
> [!TIP]
> **Dashboard Principal:** Visualización de tendencias del mercado en tiempo real.
> [Aquí puedes insertar la imagen image_d13908.png]

> **Análisis Técnico:** Gráficas de series de tiempo para activos individuales.
> [Aquí puedes insertar la imagen image_c6d6fe.png]

---

## 🛠️ Stack Tecnológico
* **Framework:** [Flutter](https://flutter.dev) (Canal Web).
* **API:** [CoinGecko V3](https://www.coingecko.com/en/api) (Endpoints de Markets y Market_Chart).
* **Gestión de Estado:** Provider.
* **Gráficas:** fl_chart.
* **Diseño:** Estilo Dashboard profesional con Dark Mode.

---

## 🏛️ Arquitectura del Proyecto
El proyecto sigue principios de **Clean Architecture** para asegurar la escalabilidad hacia modelos de Inteligencia Artificial:

- **Data Layer:** Modelado de JSON y servicios de consumo API con manejo de excepciones.
- **Presentation Layer:** Gestión de estados asíncronos (Loading/Success/Error) y UI modular.
- **Shell Layout:** Navegación persistente mediante un Main Wrapper con Side Menu.

---

## 🚀 Instalación y Ejecución

1. **Clonar el repositorio:**
   ```bash
   git clone [URL_DE_TU_REPO]
   cd cryptovision_dashboard


2. **Instalar dependencias:**
   flutter pub get


2. **Ejecutar en Web:**
    flutter run -d chrome