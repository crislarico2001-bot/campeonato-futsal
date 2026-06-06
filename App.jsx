import { BrowserRouter, Routes, Route } from 'react-router-dom'
import { AuthProvider } from './context/AuthContext'
import Navbar from './components/Navbar'
import Home from './pages/Home'
import Equipos from './pages/Equipos'
import Fixture from './pages/Fixture'
import Partidos from './pages/Partidos'
import Tabla from './pages/Tabla'
import Goleadores from './pages/Goleadores'
import Premios from './pages/Premios'
import Admin from './pages/Admin'

function App() {
  return (
    <AuthProvider>
      <BrowserRouter>
        <div className="min-h-screen bg-futsal-bg">
          <Navbar />
          <main className="p-4 md:p-6 max-w-7xl mx-auto">
            <Routes>
              <Route path="/" element={<Home />} />
              <Route path="/equipos" element={<Equipos />} />
              <Route path="/fixture" element={<Fixture />} />
              <Route path="/partidos" element={<Partidos />} />
              <Route path="/tabla" element={<Tabla />} />
              <Route path="/goleadores" element={<Goleadores />} />
              <Route path="/premios" element={<Premios />} />
              <Route path="/admin" element={<Admin />} />
            </Routes>
          </main>
          <footer className="text-center py-6 text-futsal-muted text-xs border-t border-futsal-border/30 mt-8">
            <p>Campeonato Intercolegial de Futsal - Achacachi 2026</p>
            <p className="mt-1">"Uniendo Unidades Educativas con el Deporte"</p>
          </footer>
        </div>
      </BrowserRouter>
    </AuthProvider>
  )
}

export default App
