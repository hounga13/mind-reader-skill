# MindReader Harness: El AI que a buen entendedor, pocas palabras bastan 🧠✨

> *"A buen entendedor, pocas palabras bastan... Incluso si describes tus ideas de forma vaga e imperfecta, las traducimos en código de producción perfecto y robusto."*

**MindReader Harness** es un framework de extensión de habilidades (skill) basado en agentes independientes, diseñado para herramientas modernas de codificación con IA (como Claude, Cursor, Codex y Antigravity). Intercepta solicitudes de desarrollo vagas y de alto nivel, refinándolas para producir código listo para producción.

---

## 🌍 Concepto Cultural Core

En diferentes culturas, tenemos refranes para expresar la capacidad de entender las cosas al instante sin explicaciones exhaustivas:
- **Español:** *"A buen entendedor, pocas palabras bastan"* — Rellena de forma autónoma los vacíos y el contexto del código sin necesidad de largas especificaciones.
- **Coreano:** *"개떡같이 말해도 찰떡같이 알아듣는다"* — Incluso si hablas de forma tosca (como un pastel de perro), te servimos un resultado delicioso y refinado (como un pastel de arroz).
- **Inglés:** *"A word to the wise is sufficient"* (Una palabra es suficiente para el sabio) — Lee entre líneas para entender tus verdaderas intenciones de ingeniería.

---

## 🛠️ Arquitectura de Funcionamiento

MindReader intercepta tus prompts y los divide en dos sub-agentes especializados:

```mermaid
graph TD
    User([Prompt Ambiguo]) --> Orchestrator{MindReader Orchestrator}
    Orchestrator -- "/auto" o baja densidad de contexto --> Filler[Agente Context Filler]
    Orchestrator -- "/ask" o altamente ambiguo --> Interviewer[Agente Requirement Interviewer]
    Filler --> ProductionCode[🧠 Código de Producción Autocompletado]
    Interviewer --> ClarifyingQuestions[🔍 Entrevista de Requisitos - Máx. 3 Preguntas]
```

### 1. Agente Context Filler (Modo `/auto`)
Úsalo cuando desees velocidad y confíes en que la IA tome decisiones de arquitectura sensatas. Completa automáticamente:
- Alineación del stack tecnológico.
- Manejo robusto de errores y casos límite.
- Registro de logs y métricas de diagnóstico.
- **Formato de salida:** `🧠 AI's Autonomous Interpretation` + `💻 Código Listo para Producción`

### 2. Agente Requirement Interviewer (Modo `/ask`)
Úsalo cuando el requerimiento sea demasiado vago como para adivinarlo de forma segura. Detiene la ejecución y realiza una breve entrevista:
- Limita las preguntas estrictamente a un **máximo de 3**.
- Proporciona opciones claras de opción múltiple o ejemplos concretos para que elijas fácilmente.
- **Formato de salida:** `🔍 Análisis de Requisitos Actual` + `❓ 3 Preguntas Clave para el Código Perfecto`

---

## 🚀 Estructura de Directorios

```text
├── README.md                          # Guía de usuario en Inglés
├── README_ko.md                       # Guía de usuario en Coreano
├── README_es.md                       # 본 파일 (Guía de usuario en Español)
└── .mindreader/
    ├── install.sh                     # Instalador multi-herramienta
    ├── test_harness.py                # Herramienta de simulación local
    ├── agents/
    │   ├── context-filler.md          # Contrato e instrucciones de Context Filler
    │   └── requirement-interviewer.md # Contrato e instrucciones de Interviewer
    └── skills/
        └── mindreader-orchestrator.md # Enrutador e interceptor de prompts
```

---

## 💻 Instalación

Para integrar MindReader en tu proyecto local, ejecuta el script de instalación:

```bash
chmod +x .mindreader/install.sh
./.mindreader/install.sh
```

El script detectará automáticamente los entornos activos de tus herramientas de IA (`.claude/`, `.cursorrules`, `.codex/`, etc.) y vinculará las directivas del orquestador para que se carguen al iniciar.

---

## 🧪 Simulación y Pruebas

Para probar el enrutamiento localmente antes de usarlo en tu editor:

```bash
python3 .mindreader/test_harness.py
```

Prueba a ingresar solicitudes como:
- `React login page /auto`
- `Implement payment system /ask`
- `Simple python counter` (activa la lógica de fallback por densidad del contexto)
