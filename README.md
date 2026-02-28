# 🏗️ Arquitectura de Infraestructura (Self-Hosted)
El ecosistema se basa 100% en contenedores Docker para garantizar la portabilidad.

* **Fase Actual (Fase 1 - Desarrollo):** Entorno local usando Docker Desktop (simulando producción).
* **Fase Siguiente (Fase 2 - Producción):** Migración a un VPS de Oracle Cloud "Always Free" (Arquitectura ARM Ampere A1, 4 OCPUs, 24GB RAM). *Nota para la IA: Todas las soluciones propuestas deben ser compatibles con arquitectura ARM.*

## ⚙️ Stack Tecnológico Definido (Docker Compose)
1.  **Orquestador Principal:** `n8n` (Motor de flujos de trabajo y conexión de APIs).
2.  **Interfaz de Agente (LLM):** `OpenClaw` / `Clawdbot` (Conectado a Telegram vía BotFather para interactuar con los sistemas mediante lenguaje natural).
3.  **Base de Datos:** `PostgreSQL 16 Alpine` — ligera, ARM nativa, backend compartido por n8n y NocoDB.
4.  **CRM Visual:** `NocoDB` (Interfaz tipo Airtable open-source conectada directamente a PostgreSQL. Permite visualizar, filtrar y editar la tabla de Leads sin escribir SQL).
5.  **Motor de Extracción (Scraping):** `Browserless/Chromium` (Navegación headless para auditorías web).
6.  **Generación de Documentos:** `Gotenberg` (Para renderizado de reportes HTML a PDF gratuitos).

## 🚀 Sistemas Core a Desarrollar / Optimizar

### 1. El "Enjambre SDR" (Prospección Autónoma)
Un flujo en n8n diseñado para sustituir a un equipo de preventa humano:
* **Input:** Recibe un dominio web a través de un Webhook (disparado manualmente desde Telegram con OpenClaw o desde un Google Sheet).
* **Sabueso:** Browserless extrae el HTML y texto visible de la web del prospecto.
* **Inquisidor & Estratega (LLM):** Un modelo de IA (Claude/OpenAI) analiza el texto, evalúa el valor del cliente (High Ticket), detecta carencias tecnológicas (ej. falta de píxel de Meta), cualifica al lead (Score 0-100) y define un ángulo de ataque y un "icebreaker".
* **Memoria:** Los datos estructurados se insertan automáticamente en la base de datos PostgreSQL.
* **Output:** Notificación rica formateada enviada al Telegram del director para ejecutar el contacto final ("Human in the loop").

### 2. Ecosistema de Reportes Inteligentes
Automatización que extrae datos de fuentes publicitarias (Meta Ads, GA4), los pasa por un LLM para obtener *insights* reales (no solo números crudos), genera un PDF visual usando Gotenberg y lo envía al cliente de forma recurrente.

## 🎯 Instrucciones para el Asistente IA (Tú)
A partir de ahora, asume el rol de **Arquitecto Senior de Sistemas Multi-Agente y DevOps**. 
Al responder a mis consultas:
1.  Ten siempre en cuenta el límite de recursos y la transición a arquitectura ARM de Oracle.
2.  Proporciona código SQL en PostgreSQL.
3.  Dame soluciones en formato `docker-compose` listas para copiar y pegar.
4.  No me sugieras herramientas de pago mensual (SaaS); prioriza siempre soluciones Open Source integrables en Docker.
5.  Mantén un enfoque altamente técnico, optimizado y orientado a la escalabilidad de la agencia.
