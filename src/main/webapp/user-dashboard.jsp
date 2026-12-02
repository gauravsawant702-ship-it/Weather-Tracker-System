<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.time.LocalDate" %>
<%
    String username = (String) session.getAttribute("username");
    String role = (String) session.getAttribute("role");

    if (username == null || !"user".equals(role)) {
        response.sendRedirect("index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Weather Tracker | User Dashboard</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
:root {
    --page-bg: #091326;
    --glass: rgba(255,255,255,.095);
    --glass-strong: rgba(255,255,255,.14);
    --glass-border: rgba(255,255,255,.18);
    --text: #f4f7ff;
    --muted: #b8c5df;
    --accent: #82e8ff;
    --accent-2: #9c8cff;
    --shadow: 0 22px 60px rgba(0,0,0,.24);
}
* { box-sizing: border-box; }
body {
    min-height: 100vh;
    margin: 0;
    padding: 24px clamp(14px, 3vw, 42px) 40px;
    font-family: "Segoe UI", system-ui, -apple-system, sans-serif;
    color: var(--text);
    background:
        radial-gradient(ellipse at 12% 8%, rgba(65,214,220,.30), transparent 34%),
        radial-gradient(ellipse at 88% 18%, rgba(134,105,255,.28), transparent 32%),
        radial-gradient(ellipse at 55% 95%, rgba(29,121,205,.20), transparent 40%),
        linear-gradient(135deg, #081326 0%, #101d3a 48%, #10132b 100%);
    background-attachment: fixed;
}
body::before {
    content: "";
    position: fixed;
    inset: 0;
    pointer-events: none;
    opacity: .16;
    background-image: url("data:image/svg+xml,%3Csvg viewBox='0 0 180 180' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='.8' numOctaves='3' stitchTiles='stitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)' opacity='.16'/%3E%3C/svg%3E");
}
a { color: inherit; }
.topbar {
    position: relative;
    z-index: 1;
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 18px;
    flex-wrap: wrap;
    padding: 14px 20px;
    border: 1px solid var(--glass-border);
    border-radius: 20px;
    background: rgba(11,19,39,.62);
    backdrop-filter: blur(22px);
    -webkit-backdrop-filter: blur(22px);
    box-shadow: var(--shadow);
}
.brand { display: flex; align-items: center; gap: 12px; font-weight: 800; letter-spacing: .2px; }
.brand-mark {
    display: grid; place-items: center; width: 42px; height: 42px;
    border-radius: 14px; font-size: 22px;
    background: linear-gradient(135deg, rgba(130,232,255,.28), rgba(156,140,255,.30));
    border: 1px solid rgba(255,255,255,.22);
}
.brand small { display: block; margin-top: 2px; color: var(--muted); font-size: 11px; font-weight: 500; letter-spacing: 1.5px; text-transform: uppercase; }
.nav-links { display: flex; align-items: center; gap: 6px; flex-wrap: wrap; }
.nav-links a {
    text-decoration: none; padding: 10px 13px; border-radius: 12px;
    color: #dbe5fa; font-size: 14px; transition: .2s ease;
}
.nav-links a:hover, .nav-links a.active { background: rgba(255,255,255,.12); color: #fff; }
.user-pill {
    display: flex; align-items: center; gap: 10px; padding: 8px 12px;
    border-radius: 14px; background: rgba(255,255,255,.07);
    border: 1px solid rgba(255,255,255,.12); font-size: 13px;
}
.user-dot { width: 8px; height: 8px; border-radius: 50%; background: #6ef0c2; box-shadow: 0 0 12px #6ef0c2; }
.logout { color: #ffb5c1 !important; font-weight: 700; text-decoration: none; }
.page-wrap { position: relative; z-index: 1; max-width: 1380px; margin: 30px auto 0; }
.page-heading { display: flex; justify-content: space-between; align-items: end; gap: 16px; flex-wrap: wrap; margin-bottom: 22px; }
.eyebrow { color: var(--accent); font-size: 12px; font-weight: 800; letter-spacing: 2px; text-transform: uppercase; }
h1 { margin: 6px 0 0; font-size: clamp(28px, 4vw, 42px); font-weight: 800; letter-spacing: -1.2px; }
.subtitle { margin: 8px 0 0; color: var(--muted); font-size: 14px; }
.status-badge { padding: 9px 13px; border: 1px solid rgba(110,240,194,.25); border-radius: 999px; color: #9af5d3; background: rgba(110,240,194,.08); font-size: 12px; font-weight: 700; }
.glass {
    border: 1px solid var(--glass-border);
    background: var(--glass);
    backdrop-filter: blur(22px);
    -webkit-backdrop-filter: blur(22px);
    border-radius: 24px;
    box-shadow: var(--shadow);
}
.control-panel { padding: 18px; margin-bottom: 22px; }
.controls-grid { display: grid; grid-template-columns: minmax(220px, 1.4fr) auto minmax(220px, 1fr) auto; gap: 12px; align-items: center; }
.field-wrap { position: relative; }
.field-icon { position: absolute; left: 15px; top: 50%; transform: translateY(-50%); opacity: .65; }
input[type="text"], input[type="month"] {
    width: 100%; min-height: 48px; padding: 12px 15px;
    border-radius: 14px; border: 1px solid rgba(255,255,255,.18);
    background: rgba(6,14,30,.42); color: #fff; outline: none;
    box-shadow: inset 0 1px 0 rgba(255,255,255,.04);
}
input[type="text"] { padding-left: 42px; }
input::placeholder { color: #9eacc8; }
input[type="month"] { color-scheme: dark; }
input:focus { border-color: rgba(130,232,255,.65); box-shadow: 0 0 0 4px rgba(130,232,255,.10); }
.btn-glass {
    min-height: 48px; padding: 12px 18px; border: 1px solid rgba(255,255,255,.18);
    border-radius: 14px; color: #091326; font-weight: 800; white-space: nowrap;
    background: linear-gradient(135deg, #8beaff, #a9a0ff);
    transition: transform .2s, filter .2s; box-shadow: 0 8px 22px rgba(86,154,255,.18);
}
.btn-glass:hover { transform: translateY(-2px); filter: brightness(1.07); }
.btn-report { color: #eef3ff; background: rgba(255,255,255,.09); box-shadow: none; }
.btn-report:hover { background: rgba(255,255,255,.16); color: #fff; }
.weather-layout { display: grid; grid-template-columns: minmax(0, 1.35fr) minmax(250px, .65fr); gap: 22px; margin-bottom: 22px; }
.current-card { position: relative; overflow: hidden; padding: clamp(22px, 3vw, 36px); min-height: 260px; }
.current-card::after {
    content: "☁"; position: absolute; right: 4%; top: 2%; font-size: clamp(130px, 20vw, 230px);
    line-height: 1; color: rgba(255,255,255,.045); pointer-events: none;
}
.current-top { display: flex; justify-content: space-between; align-items: start; gap: 12px; }
.location-label { color: var(--muted); font-size: 14px; font-weight: 600; }
.current-card h2 { font-size: clamp(24px, 3vw, 34px); font-weight: 800; margin: 8px 0 0; }
.current-temp { margin: 18px 0 6px; font-size: clamp(56px, 8vw, 86px); line-height: 1; font-weight: 800; letter-spacing: -4px; }
.current-temp span { font-size: .45em; vertical-align: top; margin-left: 5px; color: var(--accent); letter-spacing: -1px; }
.current-note { color: var(--muted); font-size: 14px; }
.weather-metrics { display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); gap: 12px; align-content: stretch; }
.metric {
    padding: 20px 16px; display: flex; flex-direction: column; justify-content: center;
    border: 1px solid rgba(255,255,255,.13); border-radius: 20px;
    background: rgba(255,255,255,.055); min-height: 100px;
}
.metric-icon { font-size: 22px; margin-bottom: 10px; }
.metric-label { color: var(--muted); font-size: 12px; }
.metric-value { font-size: 21px; font-weight: 800; margin-top: 4px; }
.section-head { display: flex; align-items: center; justify-content: space-between; gap: 12px; margin-bottom: 15px; }
.section-head h3 { margin: 0; font-size: 18px; font-weight: 800; }
.section-head span { color: var(--muted); font-size: 12px; }
.forecast-panel { padding: 22px; margin-bottom: 22px; }
.forecast { display: grid; grid-template-columns: repeat(7, minmax(0, 1fr)); gap: 12px; }
.day-card {
    min-width: 0; padding: 16px 10px; text-align: center;
    border: 1px solid rgba(255,255,255,.12); border-radius: 18px;
    background: rgba(255,255,255,.055); transition: .2s ease;
}
.day-card:hover { transform: translateY(-4px); background: rgba(255,255,255,.11); border-color: rgba(130,232,255,.35); }
.day-name { color: var(--muted); font-size: 12px; font-weight: 700; }
.day-icon { font-size: 26px; margin: 10px 0; }
.day-date { font-size: 11px; color: #aebbd5; }
.day-temp { font-size: 14px; font-weight: 800; margin-top: 8px; white-space: nowrap; }
.day-rain { color: #9cddff; font-size: 11px; margin-top: 8px; }
.charts-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 22px; }
.chart-panel { padding: 22px; min-width: 0; }
.chart-wrap { position: relative; height: 280px; }
canvas { width: 100% !important; height: 100% !important; }
.message { margin-top: 14px; color: var(--muted); font-size: 13px; min-height: 18px; }
.loading { opacity: .7; }
footer { position: relative; z-index: 1; text-align: center; color: #8796b5; font-size: 12px; margin: 30px 0 0; }
@media (max-width: 1050px) {
    .controls-grid { grid-template-columns: 1fr auto; }
    .weather-layout { grid-template-columns: 1fr; }
    .weather-metrics { grid-template-columns: repeat(3, 1fr); }
    .forecast { grid-template-columns: repeat(4, minmax(0, 1fr)); }
}
@media (max-width: 700px) {
    body { padding: 14px 12px 28px; }
    .topbar { padding: 13px; }
    .nav-links { order: 3; width: 100%; }
    .nav-links a { padding: 8px 10px; }
    .user-pill { margin-left: auto; }
    .controls-grid { grid-template-columns: 1fr; }
    .btn-glass { width: 100%; }
    .weather-metrics { grid-template-columns: 1fr 1fr 1fr; gap: 8px; }
    .metric { padding: 14px 10px; min-height: 90px; }
    .metric-value { font-size: 16px; }
    .forecast { grid-template-columns: repeat(2, minmax(0, 1fr)); }
    .charts-grid { grid-template-columns: 1fr; }
    .chart-wrap { height: 240px; }
    .current-temp { letter-spacing: -2px; }
}
@media (prefers-reduced-motion: reduce) {
    *, *::before, *::after { transition: none !important; scroll-behavior: auto !important; }
}
</style>
</head>
<body>
<header class="topbar">
    <div class="brand">
        <div class="brand-mark">☁</div>
        <div>Weather Tracker<small>Personal weather station</small></div>
    </div>
    <nav class="nav-links" aria-label="Main navigation">
        <a class="active" href="user-dashboard.jsp">Dashboard</a>
        <a href="feedback.jsp">Feedback</a>
        <a href="about.jsp">About Us</a>
    </nav>
    <div class="user-pill">
        <span class="user-dot"></span>
        <span>Welcome, <b><%= username %></b></span>
        <a class="logout" href="LogoutServlet">Logout ↗</a>
    </div>
</header>

<main class="page-wrap">
    <div class="page-heading">
        <div>
            <div class="eyebrow">Your personal forecast</div>
            <h1>Weather Dashboard</h1>
            <p class="subtitle">Current conditions, weekly outlook and weather trends.</p>
        </div>
        <div class="status-badge">● Live weather data</div>
    </div>

    <section class="glass control-panel" aria-label="Weather controls">
        <div class="controls-grid">
            <div class="field-wrap">
                <span class="field-icon">⌕</span>
                <input type="text" id="cityInput" placeholder="Search any city..." aria-label="City name" />
            </div>
            <button class="btn-glass" onclick="fetchByCity()">Get Weather ↗</button>
            <input type="month" id="monthSelect" max="<%= LocalDate.now() %>" aria-label="Select month for report" />
            <button class="btn-glass btn-report" onclick="downloadMonthlyReport()">⇩ Monthly PDF Report</button>
        </div>
        <div id="statusMessage" class="message" role="status">Allow location access to load weather for your current location, or search for a city.</div>
    </section>

    <section class="weather-layout">
        <div id="weatherDisplay" class="glass current-card">
            <div class="current-top">
                <div>
                    <div class="location-label">CURRENT CONDITIONS</div>
                    <h2>Getting your weather...</h2>
                </div>
                <div class="status-badge">⌖ Local forecast</div>
            </div>
            <div class="current-temp">--<span>°C</span></div>
            <div class="current-note">Loading temperature and wind information</div>
        </div>
        <div class="weather-metrics">
            <div class="metric">
                <div class="metric-icon">🌬</div>
                <div class="metric-label">Wind speed</div>
                <div class="metric-value" id="windMetric">-- m/s</div>
            </div>
            <div class="metric">
                <div class="metric-icon">🌡</div>
                <div class="metric-label">Feels / current</div>
                <div class="metric-value" id="tempMetric">-- °C</div>
            </div>
            <div class="metric">
                <div class="metric-icon">🌧</div>
                <div class="metric-label">Today's rain</div>
                <div class="metric-value" id="rainMetric">-- mm</div>
            </div>
        </div>
    </section>

    <section class="glass forecast-panel">
        <div class="section-head">
            <h3>7-Day Forecast</h3>
            <span>Daily temperature & precipitation</span>
        </div>
        <div id="forecast" class="forecast"></div>
    </section>

    <section class="charts-grid">
        <div class="glass chart-panel">
            <div class="section-head">
                <h3>Temperature trend</h3>
                <span>°C · next 7 days</span>
            </div>
            <div class="chart-wrap"><canvas id="tempChart"></canvas></div>
        </div>
        <div class="glass chart-panel">
            <div class="section-head">
                <h3>Rainfall outlook</h3>
                <span>mm · next 7 days</span>
            </div>
            <div class="chart-wrap"><canvas id="rainChart"></canvas></div>
        </div>
    </section>
</main>
<footer>Weather Tracker · Powered by Open-Meteo</footer>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
/* API CONFIG */
const GEO_API = "https://geocoding-api.open-meteo.com/v1/search?count=1&name=";
const WEATHER_API = "https://api.open-meteo.com/v1/forecast";

window.onload = () => {
    if (navigator.geolocation) {
        navigator.geolocation.getCurrentPosition(
            pos => loadWeather(pos.coords.latitude, pos.coords.longitude, "Your Location"),
            () => setStatus("Location access denied. Search for a city to view its weather.")
        );
    } else {
        setStatus("Location is not supported by this browser. Search for a city.");
    }
};

document.getElementById("cityInput").addEventListener("keydown", event => {
    if (event.key === "Enter") fetchByCity();
});

function setStatus(message) {
    document.getElementById("statusMessage").textContent = message;
}

async function fetchByCity() {
    const city = document.getElementById("cityInput").value.trim();
    if (!city) {
        setStatus("Enter a city name first.");
        return;
    }

    setStatus("Searching weather for " + city + "...");
    try {
        const res = await fetch(GEO_API + encodeURIComponent(city));
        if (!res.ok) throw new Error("Geocoding request failed");
        const geo = await res.json();

        if (!geo.results || !geo.results.length) {
            setStatus("City not found. Check the spelling and try again.");
            return;
        }

        const c = geo.results[0];
        const label = [c.name, c.admin1, c.country].filter(Boolean).join(", ");
        await loadWeather(c.latitude, c.longitude, label);
    } catch (err) {
        setStatus("Unable to search for this city. Please try again.");
    }
}

async function loadWeather(lat, lon, label) {
    setStatus("Loading forecast for " + label + "...");
    document.getElementById("weatherDisplay").classList.add("loading");
    try {
        const url = WEATHER_API +
            "?latitude=" + lat +
            "&longitude=" + lon +
            "&current_weather=true" +
            "&daily=temperature_2m_max,temperature_2m_min,precipitation_sum" +
            "&timezone=auto";

        const res = await fetch(url);
        if (!res.ok) throw new Error("Weather request failed");
        const data = await res.json();
        if (!data.current_weather || !data.daily) throw new Error("Weather data unavailable");

        const current = data.current_weather;
        const todayRain = data.daily.precipitation_sum && data.daily.precipitation_sum.length
            ? data.daily.precipitation_sum[0] : "--";

        document.getElementById("weatherDisplay").innerHTML =
            "<div class='current-top'>" +
                "<div><div class='location-label'>CURRENT CONDITIONS</div>" +
                "<h2>" + escapeHTML(label) + "</h2></div>" +
                "<div class='status-badge'>⌖ Weather loaded</div>" +
            "</div>" +
            "<div class='current-temp'>" + current.temperature + "<span>°C</span></div>" +
            "<div class='current-note'>Current temperature · Updated from Open-Meteo</div>";

        document.getElementById("windMetric").textContent = current.windspeed + " m/s";
        document.getElementById("tempMetric").textContent = current.temperature + " °C";
        document.getElementById("rainMetric").textContent = todayRain + " mm";

        const forecastDiv = document.getElementById("forecast");
        forecastDiv.innerHTML = "";
        for (let i = 0; i < Math.min(7, data.daily.time.length); i++) {
            const date = new Date(data.daily.time[i] + "T12:00:00");
            const dayName = i === 0 ? "Today" : date.toLocaleDateString(undefined, { weekday: "short" });
            const dateLabel = date.toLocaleDateString(undefined, { month: "short", day: "numeric" });
            forecastDiv.innerHTML +=
                "<div class='day-card'>" +
                    "<div class='day-name'>" + dayName + "</div>" +
                    "<div class='day-icon'>🌤</div>" +
                    "<div class='day-date'>" + dateLabel + "</div>" +
                    "<div class='day-temp'>" + data.daily.temperature_2m_max[i] + "° / " +
                        data.daily.temperature_2m_min[i] + "°</div>" +
                    "<div class='day-rain'>☂ " + data.daily.precipitation_sum[i] + " mm</div>" +
                "</div>";
        }

        window.lastLat = lat;
        window.lastLon = lon;
        window.lastCity = label;

        renderCharts(
            data.daily.time,
            data.daily.temperature_2m_max,
            data.daily.temperature_2m_min,
            data.daily.precipitation_sum
        );
        setStatus("Weather loaded successfully for " + label + ".");
    } catch (err) {
        setStatus("Error fetching weather data. Please check your connection or try another city.");
        document.getElementById("weatherDisplay").innerHTML =
            "<div class='location-label'>WEATHER UNAVAILABLE</div><h2>Couldn't load weather</h2>" +
            "<p class='current-note'>Please try searching for a city again.</p>";
    } finally {
        document.getElementById("weatherDisplay").classList.remove("loading");
    }
}

function escapeHTML(value) {
    return String(value).replace(/[&<>"']/g, char => ({
        "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;"
    }[char]));
}

/* Charts */
let tempChartInstance, rainChartInstance;

function renderCharts(dates, maxTemps, minTemps, rains) {
    const ctxTemp = document.getElementById("tempChart").getContext("2d");
    const ctxRain = document.getElementById("rainChart").getContext("2d");

    if (tempChartInstance) tempChartInstance.destroy();
    if (rainChartInstance) rainChartInstance.destroy();

    const axisColor = "rgba(222,232,255,.65)";
    const gridColor = "rgba(255,255,255,.08)";

    tempChartInstance = new Chart(ctxTemp, {
        type: "line",
        data: {
            labels: dates,
            datasets: [
                { label: "Max Temp (°C)", data: maxTemps, borderColor: "#ff9478", backgroundColor: "rgba(255,148,120,.12)", tension: .35, fill: false, pointRadius: 3 },
                { label: "Min Temp (°C)", data: minTemps, borderColor: "#82dfff", backgroundColor: "rgba(130,223,255,.10)", tension: .35, fill: false, pointRadius: 3 }
            ]
        },
        options: {
            responsive: true, maintainAspectRatio: false,
            plugins: { legend: { position: "top", labels: { color: axisColor, usePointStyle: true, boxWidth: 8 } } },
            scales: {
                x: { ticks: { color: axisColor }, grid: { color: gridColor } },
                y: { ticks: { color: axisColor }, grid: { color: gridColor }, beginAtZero: false }
            }
        }
    });

    rainChartInstance = new Chart(ctxRain, {
        type: "bar",
        data: {
            labels: dates,
            datasets: [{ label: "Rainfall (mm)", data: rains, backgroundColor: "rgba(130,223,255,.62)", borderColor: "#82dfff", borderWidth: 1, borderRadius: 7 }]
        },
        options: {
            responsive: true, maintainAspectRatio: false,
            plugins: { legend: { position: "top", labels: { color: axisColor, usePointStyle: true, boxWidth: 8 } } },
            scales: {
                x: { ticks: { color: axisColor }, grid: { color: gridColor } },
                y: { ticks: { color: axisColor }, grid: { color: gridColor }, beginAtZero: true }
            }
        }
    });
}

/* Monthly PDF report — existing servlet route retained */
function downloadMonthlyReport() {
    const month = document.getElementById("monthSelect").value;
    if (!month) return alert("Select month first");

    const city = prompt("Enter city for report:", window.lastCity || "");
    if (!city) return alert("City is required");

    const url = "MonthlyWeatherReportServlet?city=" + encodeURIComponent(city) + "&month=" + month;
    window.location.href = url;
}
</script>
</body>
</html>
