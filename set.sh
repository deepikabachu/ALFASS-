#!/bin/bash
# -----------------------------------------------------------------------------
# Project Name: Adaptive Low-Frequency Acoustic Signal Suppression System (ALFASS) Dashboard
# Target IDE: Cursor IDE / VS Code
# Tech Stack: React 18, Vite 5, Tailwind CSS v3, Recharts, Lucide React
# Description: Automates local directory scaffolding and app code injection
#              for the ALFASS unified control monitoring platform.
# -----------------------------------------------------------------------------

PROJECT_NAME="alfass-dashboard"

echo "🚀 Initializing Project Scaffold: $PROJECT_NAME..."

# Create project root directory
mkdir -p "$PROJECT_NAME"
cd "$PROJECT_NAME" || exit

# -----------------------------------------------------------------------------
# 2. Package.json Generation
# -----------------------------------------------------------------------------
echo "📦 Generating package.json with dependencies..."
cat > package.json <<EOF
{
  "name": "alfass-dashboard",
  "private": true,
  "version": "1.0.0",
  "type": "module",
  "scripts": {
    "dev": "vite",
    "build": "vite build",
    "lint": "echo 'Linting bypassed for scaffold template'",
    "preview": "vite preview"
  },
  "dependencies": {
    "react": "^18.3.1",
    "react-dom": "^18.3.1",
    "lucide-react": "^0.395.0",
    "recharts": "^2.12.7"
  },
  "devDependencies": {
    "@vitejs/plugin-react": "^4.3.1",
    "autoprefixer": "^10.4.19",
    "postcss": "^8.4.38",
    "tailwindcss": "^3.4.4",
    "vite": "^5.3.1"
  }
}
EOF

# -----------------------------------------------------------------------------
# 3. Build Tool Configuration
# -----------------------------------------------------------------------------
echo "🛠️ Creating Vite configuration..."
cat > vite.config.js <<EOF
import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'

export default defineConfig({
  plugins: [react()],
  server: {
    port: 3000,
    open: true
  }
})
EOF

echo "🛑 Creating .gitignore file..."
cat > .gitignore <<EOF
node_modules
dist
.env
.env.local
.env.development.local
.env.test.local
.env.production.local
npm-debug.log*
.DS_Store
EOF

# -----------------------------------------------------------------------------
# 4. Styling Configuration (Tailwind CSS & PostCSS)
# -----------------------------------------------------------------------------
echo "🎨 Configuring Tailwind CSS and PostCSS layers..."
cat > tailwind.config.js <<EOF
/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {
      colors: {
        industrial: {
          950: '#090d16',
          900: '#0f172a',
          800: '#1e293b',
          DEFAULT: '#3b82f6',
          amber: '#f59e0b',
          emerald: '#10b981',
          rose: '#f43f5e'
        }
      }
    },
  },
  plugins: [],
}
EOF

cat > postcss.config.js <<EOF
export default {
  plugins: {
    tailwindcss: {},
    autoprefixer: {},
  },
}
EOF

# -----------------------------------------------------------------------------
# 5. Environment Variables
# -----------------------------------------------------------------------------
echo "🌐 Injecting system environment placeholders..."
cat > .env <<EOF
VITE_APP_NAME="ALFASS Infrastructure Control Console"
VITE_API_BASE_URL="https://api.alfass.io/v1"
VITE_WS_BASE_URL="wss://api.alfass.io/v1/ws"
VITE_FREQUENCY_MIN_HZ=1
VITE_FREQUENCY_MAX_HZ=500
EOF

# -----------------------------------------------------------------------------
# 6. Source Directory & Entry Files
# -----------------------------------------------------------------------------
echo "📁 Structuring source tree architecture..."
mkdir -p src

cat > index.html <<EOF
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,<svg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 100 100%22><text y=%22.9em%22 font-size=%2290%22>🔊</text></svg>" />
    <title>ALFASS - System Control Engine</title>
  </head>
  <body class="bg-[#090d16] text-slate-100 antialiased overflow-x-hidden">
    <div id="root"></div>
    <script type="module" src="/src/main.jsx"></script>
  </body>
</html>
EOF

cat > src/index.css <<EOF
@tailwind base;
@tailwind components;
@tailwind utilities;

@layer utilities {
  .glow-emerald {
    box-shadow: 0 0 15px rgba(16, 185, 129, 0.2);
  }
  .glow-rose {
    box-shadow: 0 0 15px rgba(244, 63, 94, 0.2);
  }
}
EOF

cat > src/main.jsx <<EOF
import React from 'react'
import ReactDOM from 'react-dom/client'
import App from './App.jsx'
import './index.css'

ReactDOM.createRoot(document.getElementById('root')).render(
  <React.StrictMode>
    <App />
  </React.StrictMode>,
)
EOF

# -----------------------------------------------------------------------------
# 7. Main Application Code Injection (ALFASS Comprehensive Control Center)
# -----------------------------------------------------------------------------
echo "🧬 Injecting high-fidelity App.jsx component matrix..."
cat > src/App.jsx << 'EOF'
import React, { useState, useEffect, useRef } from 'react';
import { 
  Activity, Sliders, BarChart3, AlertTriangle, FileText, 
  ShieldAlert, RefreshCw, Radio, HardDrive, CheckCircle2, 
  XCircle, Zap, ShieldCheck, Download, Calendar, Layers
} from 'lucide-react';
import { 
  ResponsiveContainer, AreaChart, Area, XAxis, YAxis, 
  Tooltip, BarChart, Bar, CartesianGrid, Legend 
} from 'recharts';

// Initial Mock States mimicking relational database schema seeds
const initialZones = [
  {
    id: 'z-1',
    name: 'Compressor Station Alpha',
    description: 'Dual Screw Air Intake Compressors (Heavy LF Ripple)',
    suppressionEnabled: true,
    intensity: 85,
    baseDba: 88.4,
    baseDbc: 96.2,
    baseDbz: 98.7,
    currentDba: 64.1,
    currentDbc: 68.3,
    currentDbz: 70.2,
    anomalyScore: 0.12,
    algorithm: 'FxLMS Adaptive',
    octaves: [
      { name: '16 Hz', Baseline: 94, Suppressed: 72 },
      { name: '31.5 Hz', Baseline: 96, Suppressed: 68 },
      { name: '63 Hz', Baseline: 98, Suppressed: 64 },
      { name: '125 Hz', Baseline: 89, Suppressed: 61 },
      { name: '250 Hz', Baseline: 82, Suppressed: 59 },
      { name: '500 Hz', Baseline: 74, Suppressed: 55 }
    ]
  },
  {
    id: 'z-2',
    name: 'Engine Test Cell B',
    description: 'Turboprop Propulsion Rig Exhaust (1 Hz - 200 Hz)',
    suppressionEnabled: false,
    intensity: 0,
    baseDba: 94.6,
    baseDbc: 104.1,
    baseDbz: 106.8,
    currentDba: 94.6,
    currentDbc: 104.1,
    currentDbz: 106.8,
    anomalyScore: 0.68,
    algorithm: 'RLS Fast-Conv',
    octaves: [
      { name: '16 Hz', Baseline: 102, Suppressed: 102 },
      { name: '31.5 Hz', Baseline: 105, Suppressed: 105 },
      { name: '63 Hz', Baseline: 106, Suppressed: 106 },
      { name: '125 Hz', Baseline: 98, Suppressed: 98 },
      { name: '250 Hz', Baseline: 90, Suppressed: 90 },
      { name: '500 Hz', Baseline: 82, Suppressed: 82 }
    ]
  },
  {
    id: 'z-3',
    name: 'HVAC Central Plenum',
    description: 'Main Building Air Handling Fans & Induction Units',
    suppressionEnabled: true,
    intensity: 90,
    baseDba: 79.2,
    baseDbc: 86.5,
    baseDbz: 88.1,
    currentDba: 58.4,
    currentDbc: 61.2,
    currentDbz: 63.5,
    anomalyScore: 0.04,
    algorithm: 'FxLMS Adaptive',
    octaves: [
      { name: '16 Hz', Baseline: 84, Suppressed: 62 },
      { name: '31.5 Hz', Baseline: 85, Suppressed: 59 },
      { name: '63 Hz', Baseline: 88, Suppressed: 58 },
      { name: '125 Hz', Baseline: 80, Suppressed: 54 },
      { name: '250 Hz', Baseline: 72, Suppressed: 50 },
      { name: '500 Hz', Baseline: 65, Suppressed: 46 }
    ]
  },
  {
    id: 'z-4',
    name: 'Assembly South Bay',
    description: 'Automated Sheet Stamping Machinery & Heavy Presses',
    suppressionEnabled: true,
    intensity: 60,
    baseDba: 85.1,
    baseDbc: 91.4,
    baseDbz: 93.9,
    currentDba: 69.3,
    currentDbc: 73.8,
    currentDbz: 75.1,
    anomalyScore: 0.21,
    algorithm: 'LMS Hybrid Engine',
    octaves: [
      { name: '16 Hz', Baseline: 89, Suppressed: 74 },
      { name: '31.5 Hz', Baseline: 92, Suppressed: 72 },
      { name: '63 Hz', Baseline: 93, Suppressed: 69 },
      { name: '125 Hz', Baseline: 86, Suppressed: 67 },
      { name: '250 Hz', Baseline: 78, Suppressed: 63 },
      { name: '500 Hz', Baseline: 71, Suppressed: 60 }
    ]
  }
];

export default function App() {
  const [activeTab, setActiveTab] = useState('overview');
  const [zones, setZones] = useState(initialZones);
  const [selectedZoneId, setSelectedZoneId] = useState('z-1');
  const [historicalData, setHistoricalData] = useState([]);
  const [alerts, setAlerts] = useState([
    { id: 'a-1', zone: 'Engine Test Cell B', severity: 'warning', message: 'SPL approaching critical exposure boundaries (TWA tracking high)', time: '09:52 AM' },
    { id: 'a-2', zone: 'Compressor Station Alpha', severity: 'info', message: 'ML Model optimized step size mu due to ambient thermal shift', time: '09:44 AM' }
  ]);
  const [reportTemplate, setReportTemplate] = useState('osha');
  const [isGeneratingReport, setIsGeneratingReport] = useState(false);
  const canvasRef = useRef(null);

  const activeZone = zones.find(z => z.id === selectedZoneId) || zones[0];

  // Generate historical timeline simulation data
  useEffect(() => {
    const data = [];
    let baseTime = Date.now() - 30 * 60000;
    for (let i = 0; i < 30; i++) {
      data.push({
        time: new Date(baseTime + i * 60000).toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' }),
        Baseline: Math.floor(Math.random() * 6) + 92,
        Suppressed: Math.floor(Math.random() * 5) + 66
      });
    }
    setHistoricalData(data);
  }, []);

  // Live Telemetry Signal Simulation Loop
  useEffect(() => {
    const interval = setInterval(() => {
      setZones(prevZones => 
        prevZones.map(zone => {
          const delta = (Math.random() - 0.5) * 1.2;
          if (zone.suppressionEnabled) {
            const currentIntensityFactor = zone.intensity / 100;
            const targetReduction = 22 + (currentIntensityFactor * 8); 
            const calcDba = Math.max(45, zone.baseDba - targetReduction + delta);
            return {
              ...zone,
              currentDba: parseFloat(calcDba.toFixed(1)),
              currentDbc: parseFloat((calcDba + 4.2).toFixed(1)),
              currentDbz: parseFloat((calcDba + 6.1).toFixed(1)),
              anomalyScore: parseFloat(Math.max(0.01, Math.min(0.99, zone.anomalyScore + (Math.random() - 0.5) * 0.04)).toFixed(2))
            };
          } else {
            return {
              ...zone,
              currentDba: parseFloat((zone.baseDba + delta).toFixed(1)),
              currentDbc: parseFloat((zone.baseDbc + delta).toFixed(1)),
              currentDbz: parseFloat((zone.baseDbz + delta).toFixed(1)),
              anomalyScore: parseFloat(Math.max(0.4, Math.min(0.99, zone.anomalyScore + (Math.random() - 0.5) * 0.05)).toFixed(2))
            };
          }
        })
      );

      // Append to timeline metrics
      setHistoricalData(prev => {
        const next = [...prev.slice(1)];
        next.push({
          time: new Date().toLocaleTimeString([], { hour: '2-digit', minute: '2-digit', second: '2-digit' }),
          Baseline: parseFloat((activeZone.suppressionEnabled ? activeZone.baseDba : activeZone.currentDba).toFixed(1)),
          Suppressed: parseFloat(activeZone.currentDba.toFixed(1))
        });
        return next;
      });
    }, 1000);

    return () => clearInterval(interval);
  }, [activeZone]);

  // Canvas Waveform Generator (Inner-Loop DSP Simulation <2ms Representation)
  useEffect(() => {
    const canvas = canvasRef.current;
    if (!canvas) return;
    const ctx = canvas.getContext('2d');
    let animationId;
    let offset = 0;

    const render = () => {
      ctx.clearRect(0, 0, canvas.width, canvas.height);
      
      // Draw grid backgrounds
      ctx.strokeStyle = '#1e293b';
      ctx.lineWidth = 1;
      for (let i = 0; i < canvas.width; i += 40) {
        ctx.beginPath();
        ctx.moveTo(i, 0);
        ctx.lineTo(i, canvas.height);
        ctx.stroke();
      }
      for (let j = 0; j < canvas.height; j += 30) {
        ctx.beginPath();
        ctx.moveTo(0, j);
        ctx.lineTo(canvas.width, j);
        ctx.stroke();
      }

      // Generate Composite Low Frequency Sine Waves (Infrasound and Low-LF Spectrum)
      ctx.lineWidth = 2;
      
      // 1. Unattenuated Reference Baseline Wave (Red/Orange)
      ctx.strokeStyle = '#f43f5e';
      ctx.beginPath();
      for (let x = 0; x < canvas.width; x++) {
        // Multi-frequency low-range synthesis (31.5Hz + 63Hz modeling)
        const y = canvas.height / 2 + 
          Math.sin(x * 0.03 + offset) * 28 + 
          Math.sin(x * 0.07 - offset * 1.5) * 12;
        if (x === 0) ctx.moveTo(x, y); else ctx.lineTo(x, y);
      }
      ctx.stroke();

      // 2. Suppressed Output Waveform (Dynamic feedback attenuation visualization)
      ctx.strokeStyle = '#10b981';
      ctx.beginPath();
      const dampingFactor = activeZone.suppressionEnabled ? (1 - (activeZone.intensity / 115)) : 1;
      for (let x = 0; x < canvas.width; x++) {
        const antiPhaseModifier = activeZone.suppressionEnabled ? Math.sin(x * 0.03 + offset + Math.PI) * 26.5 : 0;
        const baselineNoise = Math.sin(x * 0.03 + offset) * 28 + Math.sin(x * 0.07 - offset * 1.5) * 12;
        
        const y = canvas.height / 2 + (baselineNoise + antiPhaseModifier) * dampingFactor + (Math.random() - 0.5) * 3;
        if (x === 0) ctx.moveTo(x, y); else ctx.lineTo(x, y);
      }
      ctx.stroke();

      offset += 0.07;
      animationId = requestAnimationFrame(render);
    };

    render();
    return () => cancelAnimationFrame(animationId);
  }, [activeZone]);

  const toggleSuppression = (id) => {
    setZones(prev => prev.map(z => {
      if (z.id === id) {
        const nextState = !z.suppressionEnabled;
        return {
          ...z,
          suppressionEnabled: nextState,
          intensity: nextState ? 80 : 0
        };
      }
      return z;
    }));
  };

  const handleSliderChange = (id, val) => {
    setZones(prev => prev.map(z => z.id === id ? { ...z, intensity: parseInt(val) } : z));
  };

  const clearAlert = (id) => {
    setAlerts(prev => prev.filter(a => a.id !== id));
  };

  const triggerReportGeneration = () => {
    setIsGeneratingReport(true);
    setTimeout(() => {
      setIsGeneratingReport(false);
      alert(`✅ ALFASS System Regulatory Report [${reportTemplate.toUpperCase()}] compiled and pushed to S3 object storage partition (alfass-reports/2026/).`);
    }, 1500);
  };

  return (
    <div class="min-h-screen flex bg-[#060911] text-slate-100">
      
      {/* SIDE NAVIGATION LAYOUT LAYER */}
      <nav class="w-64 bg-[#0a0f1d] border-r border-slate-800 flex flex-col justify-between shrink-0">
        <div>
          <div class="p-6 border-b border-slate-800 flex items-center space-x-3">
            <div class="p-2 bg-blue-600 rounded-lg text-white animate-pulse">
              <Radio size={22} />
            </div>
            <div>
              <h1 class="text-lg font-black tracking-wider text-white">ALFASS</h1>
              <p class="text-[10px] text-slate-400 font-mono">SYSTEM NODE v1.0.0</p>
            </div>
          </div>
          
          <div class="p-4 space-y-1">
            <button 
              onClick={() => setActiveTab('overview')}
              class={`w-full flex items-center space-x-3 px-4 py-3 rounded-lg text-sm font-medium transition ${activeTab === 'overview' ? 'bg-blue-600 text-white' : 'text-slate-400 hover:bg-slate-800/50 hover:text-white'}`}
            >
              <Activity size={18} />
              <span>Acoustic Monitor</span>
            </button>
            <button 
              onClick={() => setActiveTab('zones')}
              class={`w-full flex items-center space-x-3 px-4 py-3 rounded-lg text-sm font-medium transition ${activeTab === 'zones' ? 'bg-blue-600 text-white' : 'text-slate-400 hover:bg-slate-800/50 hover:text-white'}`}
            >
              <Sliders size={18} />
              <span>Zone Suppression</span>
            </button>
            <button 
              onClick={() => setActiveTab('analytics')}
              class={`w-full flex items-center space-x-3 px-4 py-3 rounded-lg text-sm font-medium transition ${activeTab === 'analytics' ? 'bg-blue-600 text-white' : 'text-slate-400 hover:bg-slate-800/50 hover:text-white'}`}
            >
              <BarChart3 size={18} />
              <span>KPI & Compliance</span>
            </button>
            <button 
              onClick={() => setActiveTab('health')}
              class={`w-full flex items-center space-x-3 px-4 py-3 rounded-lg text-sm font-medium transition ${activeTab === 'health' ? 'bg-blue-600 text-white' : 'text-slate-400 hover:bg-slate-800/50 hover:text-white'}`}
            >
              <Layers size={18} />
              <span>Hardware Infrastructure</span>
            </button>
          </div>
        </div>

        {/* Global Compliance Exposure Level Context */}
        <div class="p-4 m-4 bg-slate-900/60 rounded-xl border border-slate-800 text-xs">
          <div class="flex items-center space-x-2 text-amber-400 font-medium mb-2">
            <ShieldAlert size={14} />
            <span>OSHA Regulatory Status</span>
          </div>
          <p class="text-slate-400 leading-relaxed mb-2">8hr Shift TWA Action Threshold cap is mapped at 85.0 dB(A).</p>
          <div class="w-full bg-slate-800 h-2 rounded-full overflow-hidden">
            <div class="bg-gradient-to-r from-emerald-500 to-amber-500 h-full w-[74%]"></div>
          </div>
        </div>
      </nav>

      {/* VIEWPORT CONTROLLER CONTAINER */}
      <main class="flex-1 flex flex-col min-w-0">
        
        {/* TOP STATUS SUB-HEADER CONTAINER */}
        <header class="h-16 border-b border-slate-800 bg-[#0a0f1d]/70 backdrop-blur-md px-8 flex items-center justify-between">
          <div class="flex items-center space-x-4">
            <span class="text-sm font-mono text-slate-400">MONITORING CONTEXT:</span>
            <select 
              value={selectedZoneId} 
              onChange={(e) => setSelectedZoneId(e.target.value)}
              class="bg-slate-900 border border-slate-700 rounded px-3 py-1 text-xs font-semibold text-blue-400 outline-none"
            >
              {zones.map(z => (
                <option key={z.id} value={z.id}>{z.name}</option>
              ))}
            </select>
          </div>
          <div class="flex items-center space-x-4 text-xs font-mono">
            <div class="flex items-center space-x-1.5 text-emerald-400">
              <span class="w-2 h-2 rounded-full bg-emerald-400 animate-ping"></span>
              <span>EDGE GATEWAY PIPELINE IN SYNC</span>
            </div>
            <span class="text-slate-600">|</span>
            <span class="text-slate-400">LATENCY: &lt; 2.1 ms</span>
          </div>
        </header>

        {/* CONTENT SWITCHING DISPATCHER */}
        <div class="flex-1 p-8 overflow-y-auto space-y-6">
          
          {/* CRITICAL INCIDENT ALERT BOX BANNER */}
          {alerts.length > 0 && (
            <div class="space-y-2">
              {alerts.map(alert => (
                <div key={alert.id} class={`p-3 border rounded-xl flex items-center justify-between text-xs ${alert.severity === 'warning' ? 'bg-rose-500/10 border-rose-500/30 text-rose-300' : 'bg-amber-500/10 border-amber-500/30 text-amber-300'}`}>
                  <div class="flex items-center space-x-3">
                    <AlertTriangle size={16} />
                    <span><strong>[{alert.zone}]</strong> {alert.message}</span>
                  </div>
                  <button onClick={() => clearAlert(alert.id)} class="text-slate-400 hover:text-white font-bold ml-4">ACKNOWLEDGE</button>
                </div>
              ))}
            </div>
          )}

          {/* TAB CONTENT 1: ACOUSTIC MONITOR VIEW */}
          {activeTab === 'overview' && (
            <div class="space-y-6">
              
              {/* LARGE METRIC METADATA HEADLINES */}
              <div class="grid grid-cols-1 md:grid-cols-4 gap-4">
                <div class="bg-[#0a0f1d] p-5 rounded-2xl border border-slate-800 relative overflow-hidden">
                  <div class="text-xs font-mono text-slate-400 mb-1">A-WEIGHTED SPL</div>
                  <div class="text-3xl font-black font-mono tracking-tight text-white">{activeZone.currentDba} <span class="text-sm font-normal text-slate-500">dB(A)</span></div>
                  <div class="text-[11px] font-mono mt-2 text-slate-500">Unattenuated Target Base: {activeZone.baseDba}</div>
                  <div class="absolute right-3 top-3 text-blue-500/20"><Radio size={40} /></div>
                </div>
                <div class="bg-[#0a0f1d] p-5 rounded-2xl border border-slate-800 relative overflow-hidden">
                  <div class="text-xs font-mono text-slate-400 mb-1">C-WEIGHTED (LOW FREQ)</div>
                  <div class="text-3xl font-black font-mono tracking-tight text-amber-400">{activeZone.currentDbc} <span class="text-sm font-normal text-slate-500">dB(C)</span></div>
                  <div class="text-[11px] font-mono mt-2 text-slate-500">Sub-500Hz Structural Target Energy</div>
                  <div class="absolute right-3 top-3 text-amber-500/20"><Activity size={40} /></div>
                </div>
                <div class="bg-[#0a0f1d] p-5 rounded-2xl border border-slate-800 relative overflow-hidden">
                  <div class="text-xs font-mono text-slate-400 mb-1">ACTIVE SUPPRESSION INDEX</div>
                  <div class="text-3xl font-black font-mono tracking-tight text-emerald-400">
                    -{activeZone.suppressionEnabled ? (activeZone.baseDba - activeZone.currentDba).toFixed(1) : '0.0'} <span class="text-sm font-normal text-slate-500">dB</span>
                  </div>
                  <div class="text-[11px] font-mono mt-2 flex items-center space-x-1">
                    <span class={`w-1.5 h-1.5 rounded-full ${activeZone.suppressionEnabled ? 'bg-emerald-400' : 'bg-slate-500'}`}></span>
                    <span class="text-slate-400">{activeZone.suppressionEnabled ? `Active: ${activeZone.algorithm}` : 'Suppression Off'}</span>
                  </div>
                  <div class="absolute right-3 top-3 text-emerald-500/20"><Zap size={40} /></div>
                </div>
                <div class="bg-[#0a0f1d] p-5 rounded-2xl border border-slate-800 relative overflow-hidden">
                  <div class="text-xs font-mono text-slate-400 mb-1">ML ANOMALY RISK SCORE</div>
                  <div class="text-3xl font-black font-mono tracking-tight ${activeZone.anomalyScore > 0.5 ? 'text-rose-400' : 'text-slate-300'}">{activeZone.anomalyScore}</div>
                  <div class="text-[11px] font-mono mt-2 text-slate-500">LSTM Autoencoder Reconstruction Limit</div>
                  <div class="absolute right-3 top-3 text-purple-500/20"><ShieldCheck size={40} /></div>
                </div>
              </div>

              {/* LIVE EDGE DSP AUDIO DISPLAY VISUALIZER */}
              <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
                <div class="lg:col-span-2 bg-[#0a0f1d] p-6 rounded-2xl border border-slate-800 flex flex-col">
                  <div class="flex items-center justify-between mb-4">
                    <div>
                      <h2 class="text-sm font-bold text-white tracking-wide">Live Low-Frequency Oscilloscope Loop</h2>
                      <p class="text-xs text-slate-400 font-mono">Real-Time Sub-Path Convergence Feed (1 Hz - 500 Hz Target Range)</p>
                    </div>
                    <div class="flex items-center space-x-4 text-[10px] font-mono">
                      <span class="flex items-center space-x-1 text-rose-500"><span class="w-2 h-0.5 bg-rose-500 inline-block"></span><span>Raw Input Baseline</span></span>
                      <span class="flex items-center space-x-1 text-emerald-400"><span class="w-2 h-0.5 bg-emerald-400 inline-block"></span><span>FxLMS Suppressed Target</span></span>
                    </div>
                  </div>
                  <div class="bg-slate-950/80 rounded-xl p-2 flex-1 border border-slate-900">
                    <canvas ref={canvasRef} width="650" height="220" class="w-full h-56 block"></canvas>
                  </div>
                </div>

                {/* OCTAVE BAND SPECTROGRAM COMPLIANCE REPRESENTATION */}
                <div class="bg-[#0a0f1d] p-6 rounded-2xl border border-slate-800 flex flex-col">
                  <h2 class="text-sm font-bold text-white tracking-wide mb-1">IEC 61672 Class 1 Octave Spectrum</h2>
                  <p class="text-xs text-slate-400 font-mono mb-4">Live Sound Pressure Comparison per Critical Low Band</p>
                  <div class="flex-1 min-h-[220px]">
                    <ResponsiveContainer width="100%" height="100%">
                      <BarChart data={activeZone.octaves} margin={{ top: 10, right: 10, left: -20, bottom: 0 }}>
                        <XAxis dataKey="name" stroke="#64748b" fontSize={11} tickLine={false} />
                        <YAxis stroke="#64748b" fontSize={11} tickLine={false} domain={[0, 120]} />
                        <Tooltip contentStyle={{ backgroundColor: '#0f172a', borderColor: '#334155', borderRadius: '8px', fontSize: '11px' }} />
                        <Bar dataKey="Baseline" fill="#f43f5e" radius={[4, 4, 0, 0]} maxBarSize={16} />
                        <Bar dataKey="Suppressed" fill="#10b981" radius={[4, 4, 0, 0]} maxBarSize={16} />
                      </BarChart>
                    </ResponsiveContainer>
                  </div>
                </div>
              </div>

            </div>
          )}

          {/* TAB CONTENT 2: ZONE CONTROL PANEL */}
          {activeTab === 'zones' && (
            <div class="space-y-6">
              <div>
                <h2 class="text-lg font-bold text-white">Spatial Workspace Suppression Grid</h2>
                <p class="text-sm text-slate-400">Independent control loops and acoustic isolation boundaries mapping cross-zone transfer matrix coefficients.</p>
              </div>

              <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                {zones.map((zone) => {
                  const currentReduction = (zone.baseDba - zone.currentDba).toFixed(1);
                  return (
                    <div key={zone.id} class={`p-6 rounded-2xl border bg-[#0a0f1d] transition duration-200 ${selectedZoneId === zone.id ? 'border-blue-500 ring-1 ring-blue-500/20' : 'border-slate-800'}`}>
                      <div class="flex justify-between items-start mb-2">
                        <div>
                          <h3 class="text-md font-bold text-white flex items-center space-x-2">
                            <span>{zone.name}</span>
                            <span class={`w-2 h-2 rounded-full ${zone.currentDba > 85 ? 'bg-rose-500' : zone.currentDba > 75 ? 'bg-amber-500' : 'bg-emerald-500'}`}></span>
                          </h3>
                          <p class="text-xs text-slate-400 mt-0.5 leading-relaxed">{zone.description}</p>
                        </div>
                        
                        {/* TOGGLE BUTTON */}
                        <button 
                          onClick={() => toggleSuppression(zone.id)}
                          class={`px-3 py-1.5 rounded-lg text-xs font-mono font-bold tracking-wider transition ${zone.suppressionEnabled ? 'bg-emerald-500/20 text-emerald-400 border border-emerald-500/40' : 'bg-slate-800 text-slate-400 border border-slate-700'}`}
                        >
                          {zone.suppressionEnabled ? 'ANC ENABLED' : 'ANC MUTED'}
                        </button>
                      </div>

                      <div class="grid grid-cols-3 gap-2 my-4 bg-slate-950/60 p-3 rounded-xl border border-slate-900 text-center font-mono">
                        <div>
                          <div class="text-[10px] text-slate-500">BASE SPL</div>
                          <div class="text-sm font-bold text-slate-400">{zone.baseDba} dB</div>
                        </div>
                        <div>
                          <div class="text-[10px] text-slate-500">CURRENT</div>
                          <div class="text-sm font-bold text-white">{zone.currentDba} dB</div>
                        </div>
                        <div>
                          <div class="text-[10px] text-slate-500">ATTENUATION</div>
                          <div class="text-sm font-bold text-emerald-400">-{zone.suppressionEnabled ? currentReduction : '0.0'} dB</div>
                        </div>
                      </div>

                      {/* INTENSITY SLIDER */}
                      <div class="space-y-2">
                        <div class="flex justify-between text-xs font-mono">
                          <span class="text-slate-400">Inner-Loop Filter Drive Gain</span>
                          <span class="text-blue-400 font-bold">{zone.intensity}%</span>
                        </div>
                        <input 
                          type="range" 
                          min="0" 
                          max="100" 
                          value={zone.intensity} 
                          disabled={!zone.suppressionEnabled}
                          onChange={(e) => handleSliderChange(zone.id, e.target.value)}
                          class="w-full h-1.5 bg-slate-800 rounded-lg appearance-none cursor-pointer accent-blue-500 disabled:opacity-30 disabled:cursor-not-allowed"
                        />
                      </div>
                    </div>
                  );
                })}
              </div>
            </div>
          )}

          {/* TAB CONTENT 3: KPI ANALYTICS & REGULATORY REPORTS */}
          {activeTab === 'analytics' && (
            <div class="space-y-6">
              <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
                
                {/* TIMELINE TRENDS CHART */}
                <div class="lg:col-span-2 bg-[#0a0f1d] p-6 rounded-2xl border border-slate-800">
                  <div class="mb-4">
                    <h3 class="text-sm font-bold text-white">Historical Attenuation Profile</h3>
                    <p class="text-xs text-slate-400">Telemetry stream log comparison: Target zone base profile vs active filter matrix outputs.</p>
                  </div>
                  <div class="h-64">
                    <ResponsiveContainer width="100%" height="100%">
                      <AreaChart data={historicalData} margin={{ top: 10, right: 10, left: -20, bottom: 0 }}>
                        <defs>
                          <linearGradient id="colorBase" x1="0" y1="0" x2="0" y2="1">
                            <stop offset="5%" stopColor="#f43f5e" stopOpacity={0.1}/>
                            <stop offset="95%" stopColor="#f43f5e" stopOpacity={0}/>
                          </linearGradient>
                          <linearGradient id="colorSup" x1="0" y1="0" x2="0" y2="1">
                            <stop offset="5%" stopColor="#10b981" stopOpacity={0.2}/>
                            <stop offset="95%" stopColor="#10b981" stopOpacity={0}/>
                          </linearGradient>
                        </defs>
                        <CartesianGrid strokeDasharray="3 3" stroke="#1e293b" />
                        <XAxis dataKey="time" stroke="#64748b" fontSize={11} />
                        <YAxis stroke="#64748b" fontSize={11} domain={[40, 110]} />
                        <Tooltip contentStyle={{ backgroundColor: '#0f172a', borderColor: '#334155' }} />
                        <Area type="monotone" dataKey="Baseline" stroke="#f43f5e" fillOpacity={1} fill="url(#colorBase)" strokeWidth={2} />
                        <Area type="monotone" dataKey="Suppressed" stroke="#10b981" fillOpacity={1} fill="url(#colorSup)" strokeWidth={2} />
                      </AreaChart>
                    </ResponsiveContainer>
                  </div>
                </div>

                {/* AUTOMATED COMPLIANCE GENERATOR PANEL */}
                <div class="bg-[#0a0f1d] p-6 rounded-2xl border border-slate-800 flex flex-col justify-between">
                  <div>
                    <div class="flex items-center space-x-2 text-blue-400 mb-2">
                      <FileText size={18} />
                      <h3 class="text-sm font-bold text-white">Regulatory Report Builder</h3>
                    </div>
                    <p class="text-xs text-slate-400 leading-relaxed mb-4">
                      Compiles continuous hypertable logs into signed verification frameworks verifying spatial environmental profiles.
                    </p>

                    <div class="space-y-3">
                      <div>
                        <label class="block text-[11px] font-mono text-slate-400 mb-1">COMPLIANCE FRAMEWORK</label>
                        <select 
                          value={reportTemplate}
                          onChange={(e) => setReportTemplate(e.target.value)}
                          class="w-full bg-slate-950 border border-slate-800 rounded-lg p-2 text-xs font-semibold text-slate-200 outline-none"
                        >
                          <option value="osha">OSHA 29 CFR 1910.95 (Industrial Dose)</option>
                          <option value="iso">ISO 9612:2009 (Measurement Acoustic Log)</option>
                          <option value="who">WHO Occupational Directive Guideline</option>
                        </select>
                      </div>

                      <div>
                        <label class="block text-[11px] font-mono text-slate-400 mb-1">LOGGING WINDOW RESOLUTION</label>
                        <div class="flex items-center space-x-2 bg-slate-950 border border-slate-800 p-2 rounded-lg text-xs font-mono text-slate-300">
                          <Calendar size={14} class="text-slate-500" />
                          <span>Rolling 24-Hour Pipeline Rollup</span>
                        </div>
                      </div>
                    </div>
                  </div>

                  <button
                    onClick={triggerReportGeneration}
                    disabled={isGeneratingReport}
                    class="w-full mt-6 bg-blue-600 hover:bg-blue-500 disabled:bg-blue-800/50 text-white text-xs font-mono py-3 px-4 rounded-xl font-bold flex items-center justify-center space-x-2 transition"
                  >
                    <RefreshCw size={14} class={isGeneratingReport ? "animate-spin" : ""} />
                    <span>{isGeneratingReport ? "CALCULATING TWA EXPOSURE..." : "GENERATE COMPLIANCE DISPATCH"}</span>
                  </button>
                </div>

              </div>
            </div>
          )}

          {/* TAB CONTENT 4: HARDWARE INFRASTRUCTURE LAYERS */}
          {activeTab === 'health' && (
            <div class="space-y-6">
              <div>
                <h2 class="text-lg font-bold text-white">Hardware Node Infrastructure Health</h2>
                <p class="text-sm text-slate-400 font-mono text-xs">Edge Cluster Inventory: Core DSP Microcontrollers and Sensor Arrays Mapping Topology</p>
              </div>

              <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
                <div class="bg-[#0a0f1d] p-5 rounded-2xl border border-slate-800">
                  <div class="flex justify-between items-center mb-3">
                    <span class="p-2 bg-slate-950 border border-slate-800 rounded-lg text-blue-400"><HardDrive size={18} /></span>
                    <span class="text-[10px] font-mono px-2 py-0.5 rounded-full bg-emerald-500/10 text-emerald-400 border border-emerald-500/20">ONLINE</span>
                  </div>
                  <h4 class="text-xs font-bold font-mono text-slate-400">TI TMS320C6678 Cluster</h4>
                  <p class="text-xs text-white font-bold mt-1">Multi-Core DSP Processor Stack</p>
                  <div class="mt-3 text-[11px] font-mono text-slate-500 space-y-1">
                    <div>Aggregate Core Speed: 10 GHz</div>
                    <div>Thermal Profile: 44.5°C (Stable)</div>
                  </div>
                </div>

                <div class="bg-[#0a0f1d] p-5 rounded-2xl border border-slate-800">
                  <div class="flex justify-between items-center mb-3">
                    <span class="p-2 bg-slate-950 border border-slate-800 rounded-lg text-amber-400"><Radio size={18} /></span>
                    <span class="text-[10px] font-mono px-2 py-0.5 rounded-full bg-emerald-500/10 text-emerald-400 border border-emerald-500/20">CALIBRATED</span>
                  </div>
                  <h4 class="text-xs font-bold font-mono text-slate-400">MEMS + Condenser Sensor Grid</h4>
                  <p class="text-xs text-white font-bold mt-1">Class-1 Hardware Array Mapping</p>
                  <div class="mt-3 text-[11px] font-mono text-slate-500 space-y-1">
                    <div>Reference Check: Auto-94 dB (OK)</div>
                    <div>Calibration Drift Level: &lt; 0.04 dB</div>
                  </div>
                </div>

                <div class="bg-[#0a0f1d] p-5 rounded-2xl border border-slate-800">
                  <div class="flex justify-between items-center mb-3">
                    <span class="p-2 bg-slate-950 border border-slate-800 rounded-lg text-purple-400"><Layers size={18} /></span>
                    <span class="text-[10px] font-mono px-2 py-0.5 rounded-full bg-emerald-500/10 text-emerald-400 border border-emerald-500/20">ACTIVE</span>
                  </div>
                  <h4 class="text-xs font-bold font-mono text-slate-400">Kafka Data Broker Broker Layer</h4>
                  <p class="text-xs text-white font-bold mt-1">Message Routing Bus Stream</p>
                  <div class="mt-3 text-[11px] font-mono text-slate-500 space-y-1">
                    <div>Topic Pipeline: sensor.raw</div>
                    <div>Consumer Group Lag Metric: 0 ms</div>
                  </div>
                </div>
              </div>
            </div>
          )}

        </div>
      </main>
    </div>
  );
}
EOF

# -----------------------------------------------------------------------------
# 8. Output & Execution Guidance
# -----------------------------------------------------------------------------
echo ""
echo "========================================================================"
echo "🎉 ALFASS Acoustic Suppression App Layer Scaffolded Successfully!"
echo "========================================================================"
echo "Next step initialization sequence to run local development environment:"
echo ""
echo "  1. Move into project directory root:"
echo "     $ cd $PROJECT_NAME"
echo ""
echo "  2. Install pinned dependencies mapping package.json matrix:"
echo "     $ npm install"
echo ""
echo "  3. Launch real-time local Vite pipeline server (mapped to port 3000):"
echo "     $ npm run dev"
echo "========================================================================"
echo ""
EOF
chmod +x setup.sh