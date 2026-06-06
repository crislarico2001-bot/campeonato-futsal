-- ============================================
-- CAMPEONATO INTERCOLEGIAL FUTSAL - ACHACACHI 2026
-- Base de datos completa para Supabase
-- ============================================

-- Tabla de equipos
CREATE TABLE IF NOT EXISTS equipos (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  nombre TEXT NOT NULL,
  unidad_educativa TEXT NOT NULL,
  categoria TEXT NOT NULL CHECK (categoria IN ('Varones', 'Damas')),
  logo_url TEXT,
  color TEXT DEFAULT '#70152e',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Tabla de jugadores
CREATE TABLE IF NOT EXISTS jugadores (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  equipo_id UUID REFERENCES equipos(id) ON DELETE CASCADE,
  nombre TEXT NOT NULL,
  dorsal INTEGER,
  posicion TEXT CHECK (posicion IN ('Portero', 'Pívot', 'Ala derecha', 'Ala izquierda', 'Cierre')),
  goles INTEGER DEFAULT 0,
  amarillas INTEGER DEFAULT 0,
  rojas INTEGER DEFAULT 0,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Tabla de partidos
CREATE TABLE IF NOT EXISTS partidos (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  jornada INTEGER NOT NULL,
  equipo_local_id UUID REFERENCES equipos(id),
  equipo_visitante_id UUID REFERENCES equipos(id),
  goles_local INTEGER DEFAULT 0,
  goles_visitante INTEGER DEFAULT 0,
  estado TEXT DEFAULT 'Pendiente' CHECK (estado IN ('Pendiente', 'En juego', 'Finalizado')),
  fecha DATE,
  hora TIME,
  cancha TEXT DEFAULT 'Cancha Salvajes',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Tabla de goles detallados
CREATE TABLE IF NOT EXISTS goles (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  partido_id UUID REFERENCES partidos(id) ON DELETE CASCADE,
  jugador_id UUID REFERENCES jugadores(id),
  equipo_id UUID REFERENCES equipos(id),
  minuto INTEGER,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Tabla de tarjetas
CREATE TABLE IF NOT EXISTS tarjetas (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  partido_id UUID REFERENCES partidos(id) ON DELETE CASCADE,
  jugador_id UUID REFERENCES jugadores(id),
  tipo TEXT CHECK (tipo IN ('Amarilla', 'Roja')),
  minuto INTEGER,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Tabla de premios individuales
CREATE TABLE IF NOT EXISTS premios (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  categoria TEXT NOT NULL CHECK (categoria IN ('Varones', 'Damas')),
  tipo TEXT NOT NULL CHECK (tipo IN ('Mejor portero', 'Mejor pívot', 'Mejor ala derecha', 'Mejor ala izquierda', 'Mejor cierre')),
  jugador_id UUID REFERENCES jugadores(id),
  equipo_id UUID REFERENCES equipos(id),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- ============================================
-- POLÍTICAS DE SEGURIDAD (RLS)
-- ============================================

ALTER TABLE equipos ENABLE ROW LEVEL SECURITY;
ALTER TABLE jugadores ENABLE ROW LEVEL SECURITY;
ALTER TABLE partidos ENABLE ROW LEVEL SECURITY;
ALTER TABLE goles ENABLE ROW LEVEL SECURITY;
ALTER TABLE tarjetas ENABLE ROW LEVEL SECURITY;
ALTER TABLE premios ENABLE ROW LEVEL SECURITY;

-- Permitir lectura pública
CREATE POLICY IF NOT EXISTS "lectura_publica_equipos" ON equipos FOR SELECT USING (true);
CREATE POLICY IF NOT EXISTS "lectura_publica_jugadores" ON jugadores FOR SELECT USING (true);
CREATE POLICY IF NOT EXISTS "lectura_publica_partidos" ON partidos FOR SELECT USING (true);
CREATE POLICY IF NOT EXISTS "lectura_publica_goles" ON goles FOR SELECT USING (true);
CREATE POLICY IF NOT EXISTS "lectura_publica_tarjetas" ON tarjetas FOR SELECT USING (true);
CREATE POLICY IF NOT EXISTS "lectura_publica_premios" ON premios FOR SELECT USING (true);

-- Permitir escritura pública (control de admin en frontend)
CREATE POLICY IF NOT EXISTS "escritura_publica_equipos" ON equipos FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY IF NOT EXISTS "escritura_publica_jugadores" ON jugadores FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY IF NOT EXISTS "escritura_publica_partidos" ON partidos FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY IF NOT EXISTS "escritura_publica_goles" ON goles FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY IF NOT EXISTS "escritura_publica_tarjetas" ON tarjetas FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY IF NOT EXISTS "escritura_publica_premios" ON premios FOR ALL USING (true) WITH CHECK (true);
