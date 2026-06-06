# ⚽ Campeonato Intercolegial de Futsal - Achacachi 2026

Sistema web profesional para gestión de campeonatos de futsal, construido con **React + Vite + Tailwind CSS + Supabase**.

![Paleta](https://img.shields.io/badge/Paleta-Vino%2FRojo%20Oscuro-70152e)
![React](https://img.shields.io/badge/React-18-61DAFB?logo=react)
![Supabase](https://img.shields.io/badge/Supabase-Database-3ECF8E?logo=supabase)

---

## 🎨 Paleta de Colores

| Color | HEX | Uso |
|-------|-----|-----|
| Fondo base | `#2b0000` | Fondo principal |
| Acento oscuro | `#3f0814` | Tarjetas, contenedores |
| Secundario | `#570e21` | Headers, navbar |
| Primario | `#70152e` | Botones, énfasis |

---

## 📁 Estructura del Proyecto

```
campeonato-futsal/
├── public/
├── src/
│   ├── components/
│   │   ├── Navbar.jsx           # Navegación principal
│   │   ├── TablaPosiciones.jsx  # Tabla automática (calcula en tiempo real)
│   │   ├── PartidosList.jsx     # Lista de partidos con edición de resultados
│   │   ├── EquiposList.jsx      # Lista de equipos expandible
│   │   ├── GoleadoresList.jsx   # Tabla de goleadores
│   │   └── AdminPanel.jsx       # Panel completo de administración
│   ├── pages/
│   │   ├── Home.jsx             # Página de inicio
│   │   ├── Equipos.jsx          # Ver equipos por categoría
│   │   ├── Fixture.jsx          # Calendario por jornadas
│   │   ├── Partidos.jsx         # Todos los partidos
│   │   ├── Tabla.jsx            # Tabla de posiciones
│   │   ├── Goleadores.jsx       # Goleadores del torneo
│   │   ├── Premios.jsx          # Reconocimientos individuales
│   │   └── Admin.jsx            # Login + Panel admin
│   ├── context/
│   │   └── AuthContext.jsx      # Autenticación admin
│   ├── lib/
│   │   └── supabase.js          # Cliente Supabase
│   ├── App.jsx                  # Rutas
│   ├── main.jsx                 # Entry point
│   └── index.css                # Estilos Tailwind
├── index.html
├── package.json
├── tailwind.config.js
├── postcss.config.js
├── vite.config.js
└── supabase_schema.sql          # Script SQL para la base de datos
```

---

## 🚀 Instalación y Ejecución Local

### 1. Requisitos previos
- [Node.js](https://nodejs.org) (LTS)
- [Git](https://git-scm.com)

### 2. Instalar dependencias
```bash
npm install
```

### 3. Ejecutar en desarrollo
```bash
npm run dev
```
Abre **http://localhost:5173** en tu navegador.

### 4. Build para producción
```bash
npm run build
```

---

## 🗄️ Configuración de Supabase

### Paso 1: Crear tablas
1. Ve a tu proyecto en [Supabase](https://supabase.com)
2. Abre **SQL Editor** → **New query**
3. Copia y pega todo el contenido de `supabase_schema.sql`
4. Ejecuta con el botón verde **Run**

### Paso 2: Verificar credenciales
Las credenciales ya están configuradas en `src/lib/supabase.js`:
- **URL**: `https://hjwsgxkiudmpoitlwoaa.supabase.co`
- **Anon Key**: `eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...`

---

## 🔐 Modo Administrador

| Campo | Valor |
|-------|-------|
| Contraseña | `Jheims777.` |

Accede desde el navbar o ve a `/admin`. Desde el panel puedes:

### 7 secciones de control:

| Sección | Qué puedes hacer |
|---------|-----------------|
| **Equipos** | Agregar/eliminar equipos (nombre, unidad educativa, categoría, color) |
| **Jugadores** | Agregar jugadores (nombre, dorsal, posición, equipo) |
| **Fixture** | Generar fixture automático "todos vs todos" con distribución en jornadas |
| **Resultados** | Agregar partidos manualmente, editar resultados, cambiar estado |
| **Goles** | Registrar goles por jugador y minuto |
| **Tarjetas** | Registrar tarjetas amarillas/rojas por jugador y minuto |
| **Premios** | Asignar reconocimientos individuales |

---

## 📊 Funcionalidades del Sitio Público

| Página | Descripción |
|--------|-------------|
| **Inicio** | Info del evento, navegación rápida |
| **Equipos** | Lista expandible con plantel de jugadores |
| **Fixture** | Calendario por jornadas con navegación |
| **Partidos** | Todos los partidos, filtro por jornada |
| **Posiciones** | **Tabla automática** - se recalcula al instante al guardar resultados |
| **Goleadores** | Ranking de goleadores |
| **Premios** | Reconocimientos individuales + premiación general |

### Sistema de puntaje:
- ✅ Victoria: **3 puntos**
- ➖ Empate: **1 punto**
- ❌ Derrota: **0 puntos**

### Criterios de desempate:
1. Puntos
2. Diferencia de gol
3. Goles a favor

---

## 🌐 Deploy en Vercel

### Paso 1: Subir a GitHub
```bash
git init
git add .
git commit -m "v1.0 - Campeonato Futsal"
git remote add origin https://github.com/crislarico2001-bot/campeonato-futsal.git
git push -u origin main
```

### Paso 2: Conectar Vercel
1. Ve a [vercel.com](https://vercel.com) y regístrate con GitHub
2. Clic en **"Add New Project"**
3. Selecciona tu repositorio
4. Framework preset: **Vite**
5. Clic en **Deploy**

Tu sitio estará en: `https://campeonato-futsal.vercel.app`

---

## 📱 Responsive

El sitio está optimizado para:
- 💻 Desktop
- 📱 Mobile
- 📱 Tablet

---

## 🛠️ Tecnologías

- **React 18** + Vite
- **Tailwind CSS** para estilos
- **Supabase** como base de datos
- **React Router** para navegación
- **Lucide React** para iconos

---

## 📞 Información del Evento

| Dato | Valor |
|------|-------|
| Nombre | Campeonato Intercolegial de Futsal |
| Lema | "Uniendo Unidades Educativas con el Deporte" |
| Lugar | Cancha Salvajes - Achacachi |
| Fecha | 19 de abril de 2026 |
| Hora | 9:00 a.m. |
| Inscripción | 35 Bs por equipo |
| Contacto | 64138645 |
| Categorías | Varones y Damas |
| Nivel | Secundario |

---

## ⚽ Datos del Campeonato

- **Formato**: Todos vs todos (sólo ida)
- **Equipos**: Tú los agregas desde el panel admin
- **Mínimo jugadores**: 5
- **Máximo jugadores**: 12
- **Sanciones**: Tarjeta amarilla 5 Bs, roja 10 Bs + suspensión

---

**Desarrollado para el Campeonato Intercolegial de Futsal - Achacachi 2026** ⚽🏆
