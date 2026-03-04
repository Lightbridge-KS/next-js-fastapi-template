"use client";

import { useEffect, useState } from "react";

// --- Types ---

interface WeatherForecast {
  city: string;
  date: string;
  temperature_c: number;
  condition: string;
}

interface ApiResponse {
  forecasts: WeatherForecast[];
}

// --- Helpers ---

/** Resolve API base URL depending on environment.
 *  - Dev (Next.js dev server):  proxy to FastAPI at localhost:8000
 *  - Prod (served by FastAPI): same origin, so "" works.
 */
function getApiBase(): string {
  if (typeof window === "undefined") return "";
  // When running Next.js dev server, API lives on a different port.
  if (window.location.port === "3000") return "http://localhost:8000";
  return "";
}

// --- Component ---

export default function Home() {
  const [forecasts, setForecasts] = useState<WeatherForecast[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    const fetchWeather = async () => {
      try {
        const res = await fetch(`${getApiBase()}/api/weather`);
        if (!res.ok) throw new Error(`HTTP ${res.status}`);
        const data: ApiResponse = await res.json();
        setForecasts(data.forecasts);
      } catch (err) {
        setError(err instanceof Error ? err.message : "Unknown error");
      } finally {
        setLoading(false);
      }
    };

    fetchWeather();
  }, []);

  return (
    <main style={{ maxWidth: 640, margin: "2rem auto", fontFamily: "system-ui, sans-serif" }}>
      <h1>🌤 Weather Forecast</h1>
      <p style={{ color: "#666" }}>
        Data fetched from <code>/api/weather</code> (FastAPI)
      </p>

      {loading && <p>Loading…</p>}
      {error && <p style={{ color: "red" }}>Error: {error}</p>}

      {!loading && !error && (
        <table style={{ width: "100%", borderCollapse: "collapse", marginTop: "1rem" }}>
          <thead>
            <tr style={{ borderBottom: "2px solid #ddd", textAlign: "left" }}>
              <th style={{ padding: "0.5rem" }}>City</th>
              <th style={{ padding: "0.5rem" }}>Date</th>
              <th style={{ padding: "0.5rem" }}>Temp (°C)</th>
              <th style={{ padding: "0.5rem" }}>Condition</th>
            </tr>
          </thead>
          <tbody>
            {forecasts.map((f, i) => (
              <tr key={i} style={{ borderBottom: "1px solid #eee" }}>
                <td style={{ padding: "0.5rem" }}>{f.city}</td>
                <td style={{ padding: "0.5rem" }}>{f.date}</td>
                <td style={{ padding: "0.5rem" }}>{f.temperature_c}</td>
                <td style={{ padding: "0.5rem" }}>{f.condition}</td>
              </tr>
            ))}
          </tbody>
        </table>
      )}
    </main>
  );
}
