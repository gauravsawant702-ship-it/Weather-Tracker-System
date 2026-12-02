<%@ page contentType="text/html;charset=UTF-8" %>
<%
    String username = (String) session.getAttribute("username");
    String safeUsername = username == null ? "" : username
        .replace("&", "&amp;")
        .replace("<", "&lt;")
        .replace(">", "&gt;")
        .replace("\"", "&quot;")
        .replace("'", "&#39;");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Weather Tracker | Live Weather</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
:root {
    color-scheme: dark;
    --page-bg: #07152e;
    --page-bg-2: #123a70;
    --text: #f5f8ff;
    --muted: #c1d2eb;
    --glass: rgba(255,255,255,.105);
    --glass-strong: rgba(255,255,255,.16);
    --glass-border: rgba(255,255,255,.2);
    --nav-bg: rgba(4,13,29,.48);
    --accent: #ffc857;
    --accent-text: #172033;
    --shadow: 0 20px 60px rgba(0,0,0,.2);
}
body.light {
    color-scheme: light;
    --page-bg: #dceafa;
    --page-bg-2: #9bbfe9;
    --text: #14233b;
    --muted: #435b7a;
    --glass: rgba(255,255,255,.42);
    --glass-strong: rgba(255,255,255,.62);
    --glass-border: rgba(255,255,255,.65);
    --nav-bg: rgba(255,255,255,.48);
    --accent: #ffb52e;
    --accent-text: #172033;
    --shadow: 0 20px 60px rgba(35,65,100,.12);
}
* { box-sizing: border-box; }
body {
    min-height: 100vh;
    margin: 0;
    padding: 22px clamp(14px, 3vw, 42px) 40px;
    font-family: "Segoe UI", system-ui, sans-serif;
    color: var(--text);
    background:
        radial-gradient(circle at 12% 12%, rgba(71,154,255,.28), transparent 32%),
        radial-gradient(circle at 90% 80%, rgba(110,91,255,.22), transparent 28%),
        linear-gradient(135deg, var(--page-bg), var(--page-bg-2));
    background-attachment: fixed;
    transition: background .25s ease, color .25s ease;
}
a { color: inherit; text-decoration: none; }
.glass {
    background: var(--glass);
    border: 1px solid var(--glass-border);
    box-shadow: var(--shadow);
    backdrop-filter: blur(18px);
    -webkit-backdrop-filter: blur(18px);
}
.topbar {
    position: sticky;
    top: 12px;
    z-index: 20;
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 16px;
    padding: 13px 20px;
    border-radius: 20px;
    background: var(--nav-bg);
    border: 1px solid var(--glass-border);
    backdrop-filter: blur(18px);
    -webkit-backdrop-filter: blur(18px);
}
.brand {
    display: flex;
    align-items: center;
    gap: 10px;
    font-size: 1.1rem;
    font-weight: 750;
    letter-spacing: .2px;
}
.brand-icon { font-size: 1.7rem; }
.nav-actions { display: flex; align-items: center; gap: 9px; flex-wrap: wrap; }
.nav-link-custom { padding: 8px 10px; border-radius: 10px; color: var(--text); }
.nav-link-custom:hover { background: var(--glass-strong); }
.btn-theme, .btn-accent {
    border: 0;
    border-radius: 999px;
    padding: 9px 15px;
    font-weight: 700;
    color: var(--accent-text);
    background: var(--accent);
}
.btn-theme:hover, .btn-accent:hover { filter: brightness(1.06); }
.btn-soft {
    color: var(--text);
    background: var(--glass);
    border: 1px solid var(--glass-border);
    border-radius: 999px;
}
.btn-soft:hover { color: var(--text); background: var(--glass-strong); }
.page-wrap { max-width: 1180px; margin: 38px auto 0; }
.hero-heading { text-align: center; margin-bottom: 25px; }
.eyebrow {
    display: inline-block;
    color: var(--muted);
    font-size: .78rem;
    font-weight: 800;
    letter-spacing: 2px;
    text-transform: uppercase;
    margin-bottom: 10px;
}
.hero-heading h1 { font-size: clamp(2rem, 4vw, 3.15rem); font-weight: 800; letter-spacing: -1.2px; margin: 0; }
.hero-heading p { color: var(--muted); margin: 10px 0 0; }
.search-row { max-width: 720px; margin: 0 auto 25px; display: flex; gap: 10px; }
.search-box {
    flex: 1; min-width: 0; color: var(--text) !important;
    background: var(--glass) !important; border: 1px solid var(--glass-border) !important;
    border-radius: 14px !important; padding: 13px 17px !important;
    box-shadow: none !important;
}
.search-box::placeholder { color: var(--muted); }
.search-box:focus { border-color: rgba(255,200,87,.8) !important; }
.current-panel { border-radius: 28px; padding: clamp(20px, 4vw, 36px); margin-bottom: 20px; }
.current-top { display: flex; justify-content: space-between; align-items: flex-start; gap: 16px; }
.location-name { font-size: clamp(1.5rem, 3vw, 2.15rem); font-weight: 800; margin: 0; }
.local-time { color: var(--muted); font-size: .9rem; margin-top: 6px; }
.current-main { display: flex; align-items: center; justify-content: center; gap: clamp(20px, 5vw, 60px); padding: 22px 0 26px; }
.weather-symbol { font-size: clamp(4.5rem, 10vw, 7rem); line-height: 1; filter: drop-shadow(0 10px 20px rgba(0,0,0,.12)); }
.temperature { font-size: clamp(4rem, 9vw, 6.8rem); line-height: .95; font-weight: 850; letter-spacing: -4px; }
.temperature sup { font-size: .34em; vertical-align: top; letter-spacing: 0; }
.condition { font-size: 1.2rem; font-weight: 650; margin-top: 13px; }
.feels-like { color: var(--muted); margin-top: 5px; }
.panel-label { color: var(--muted); font-size: .78rem; font-weight: 800; letter-spacing: 1.5px; text-transform: uppercase; }
.section-heading { display: flex; align-items: center; justify-content: space-between; gap: 12px; margin: 28px 0 14px; }
.section-heading h2 { font-size: 1.25rem; font-weight: 800; margin: 0; }
.section-heading span { color: var(--muted); font-size: .88rem; }
.details-grid { display: grid; grid-template-columns: repeat(4, minmax(0,1fr)); gap: 13px; }
.detail-card { min-height: 125px; border-radius: 19px; padding: 18px; }
.detail-title { color: var(--muted); font-size: .88rem; display: flex; align-items: center; gap: 8px; }
.detail-value { font-size: clamp(1.25rem, 2.2vw, 1.75rem); font-weight: 800; margin-top: 12px; }
.detail-note { color: var(--muted); font-size: .78rem; margin-top: 3px; }
.forecast-grid { display: grid; grid-template-columns: repeat(7, minmax(0,1fr)); gap: 12px; }
.forecast-card { text-align: center; border-radius: 18px; padding: 17px 10px; transition: transform .2s ease, background .2s ease; }
.forecast-card:hover { transform: translateY(-4px); background: var(--glass-strong); }
.forecast-day { font-weight: 750; font-size: .9rem; }
.forecast-icon { font-size: 2rem; margin: 10px 0; }
.forecast-condition { color: var(--muted); font-size: .75rem; min-height: 30px; }
.forecast-temps { font-weight: 800; margin-top: 8px; font-size: .9rem; }
.forecast-rain { color: var(--muted); font-size: .75rem; margin-top: 5px; }
.sun-card, .aqi-card { border-radius: 20px; padding: 20px; height: 100%; }
.sun-times { display: flex; justify-content: space-around; gap: 18px; margin-top: 16px; }
.sun-time { display: flex; align-items: center; gap: 10px; }
.sun-time strong { display: block; font-size: 1.1rem; }
.sun-time small { color: var(--muted); }
.aqi-value { font-size: 2.4rem; font-weight: 850; margin-top: 10px; }
.aqi-pill { display: inline-block; border-radius: 999px; padding: 5px 12px; background: var(--glass-strong); font-size: .82rem; font-weight: 750; }
.aqi-bar { height: 8px; border-radius: 20px; margin-top: 16px; background: linear-gradient(90deg,#4caf50,#cddc39,#ffc107,#ff7043,#e53935,#7e57c2); }
.aqi-caption { display: flex; justify-content: space-between; color: var(--muted); font-size: .72rem; margin-top: 5px; }
.loading { color: var(--muted); text-align: center; padding: 35px 10px; }
.error-text { color: #ffb4b4; }
.footer { text-align: center; color: var(--muted); font-size: .82rem; margin-top: 35px; }
#airQualityDetails { color: var(--muted); font-size: .85rem; margin-top: 8px; }
@media (max-width: 900px) {
    .details-grid { grid-template-columns: repeat(2, minmax(0,1fr)); }
    .forecast-grid { grid-template-columns: repeat(4, minmax(0,1fr)); }
}
@media (max-width: 600px) {
    body { padding: 12px 12px 28px; }
    .topbar { top: 6px; padding: 12px; border-radius: 16px; align-items: flex-start; }
    .brand-text { display: none; }
    .nav-actions { gap: 5px; justify-content: flex-end; }
    .nav-link-custom { padding: 7px; font-size: .85rem; }
    .page-wrap { margin-top: 28px; }
    .search-row { flex-wrap: wrap; }
    .search-box { flex-basis: 100%; }
    .current-panel { border-radius: 22px; }
    .current-top { flex-direction: column; }
    .current-main { gap: 18px; }
    .temperature { letter-spacing: -2px; }
    .details-grid { gap: 9px; }
    .detail-card { min-height: 110px; padding: 14px; }
    .forecast-grid { grid-template-columns: repeat(2, minmax(0,1fr)); }
    .sun-times { flex-direction: column; }
}
@media (prefers-reduced-motion: reduce) {
    *, *::before, *::after { transition: none !important; animation: none !important; }
}
</style>
</head>
<body>

<nav class="topbar">
    <a class="brand" href="index.jsp">
        <span class="brand-icon">🌦️</span>
        <span class="brand-text">Weather Tracker</span>
    </a>
    <div class="nav-actions">
        <a class="nav-link-custom" href="index.jsp">Home</a>
        <button class="btn-theme" type="button" onclick="toggleTheme()" aria-label="Toggle light or dark theme">🌙 / ☀️</button>
        <% if (username != null) { %>
            <span class="nav-link-custom">Welcome, <b><%= safeUsername %></b></span>
            <a class="btn btn-warning btn-sm" href="user-dashboard.jsp">Dashboard</a>
            <a class="btn btn-outline-warning btn-sm" href="LogoutServlet">Logout</a>
        <% } else { %>
            <a class="btn btn-warning btn-sm" href="login.jsp">Login</a>
            <a class="btn btn-success btn-sm" href="register.jsp">Register</a>
        <% } %>
    </div>
</nav>

<main class="page-wrap">
    <header class="hero-heading">
        <span class="eyebrow">Weather at a glance</span>
        <h1>Know your weather.<br>Plan your day.</h1>
        <p>Live conditions, a 7-day outlook and helpful weather details.</p>
    </header>

    <div class="search-row">
        <input type="text" id="cityInput" class="form-control search-box"
               placeholder="Search for a city..." autocomplete="off"
               aria-label="Search city">
        <button class="btn-accent" type="button" onclick="restrictedSearch()">Search</button>
        <button class="btn btn-soft" type="button" onclick="refreshLocation()" title="Use my current location">📍</button>
    </div>

    <section class="glass current-panel" aria-live="polite">
        <div class="current-top">
            <div>
                <div class="panel-label">Current weather</div>
                <h2 class="location-name" id="locationName">Detecting your location...</h2>
                <div class="local-time" id="localTime">Getting local time...</div>
            </div>
            <div class="d-flex gap-2 align-items-center">
                <span class="aqi-pill" id="currentConditionPill">Live weather</span>
                <button class="btn btn-soft btn-sm" type="button" onclick="toggleUnits()" id="unitButton">°C / °F</button>
            </div>
        </div>
        <div class="current-main">
            <div class="weather-symbol" id="weatherIcon">🌤️</div>
            <div>
                <div class="temperature" id="temperature">--<sup>°C</sup></div>
                <div class="condition" id="conditionText">Loading conditions...</div>
                <div class="feels-like" id="feelsLike">Feels like --</div>
            </div>
        </div>
        <div class="d-flex justify-content-between flex-wrap gap-2">
            <span class="panel-label" id="updatedAt">Weather data from Open-Meteo</span>
            <span class="panel-label" id="timezoneLabel"></span>
        </div>
    </section>

    <div class="section-heading">
        <h2>Weather details</h2>
        <span>More than just temperature</span>
    </div>
    <section class="details-grid" id="detailsGrid">
        <div class="glass detail-card"><div class="detail-title">💧 Humidity</div><div class="detail-value">--</div></div>
        <div class="glass detail-card"><div class="detail-title">💨 Wind</div><div class="detail-value">--</div></div>
        <div class="glass detail-card"><div class="detail-title">🌬️ Wind gusts</div><div class="detail-value">--</div></div>
        <div class="glass detail-card"><div class="detail-title">☁️ Cloud cover</div><div class="detail-value">--</div></div>
    </section>

    <div class="section-heading">
        <h2>7-day forecast</h2>
        <span>Daily high & low</span>
    </div>
    <section class="forecast-grid" id="forecast">
        <div class="glass forecast-card loading">Loading forecast...</div>
    </section>

    <div class="section-heading">
        <h2>Sun & air quality</h2>
        <span>Today's extra details</span>
    </div>
    <section class="row g-3">
        <div class="col-lg-6">
            <div class="glass sun-card">
                <div class="panel-label">Sunrise & sunset</div>
                <div class="sun-times">
                    <div class="sun-time"><span style="font-size:2rem">🌅</span><div><small>Sunrise</small><strong id="sunrise">--:--</strong></div></div>
                    <div class="sun-time"><span style="font-size:2rem">🌇</span><div><small>Sunset</small><strong id="sunset">--:--</strong></div></div>
                </div>
                <div class="detail-note mt-3" id="uvIndex">Today's maximum UV index: --</div>
            </div>
        </div>
        <div class="col-lg-6">
            <div class="glass aqi-card">
                <div class="panel-label">Air quality</div>
                <div class="d-flex align-items-center justify-content-between gap-3 flex-wrap">
                    <div><div class="aqi-value" id="aqiValue">--</div><div class="detail-note">US AQI</div></div>
                    <span class="aqi-pill" id="aqiCategory">Checking...</span>
                </div>
                <div class="aqi-bar"></div>
                <div class="aqi-caption"><span>Good</span><span>Moderate</span><span>Unhealthy</span>
                </div>
                <div id="airQualityDetails">Fetching air quality data...</div>
            </div>
        </div>
    </section>
    <footer class="footer">Weather data powered by Open-Meteo • Location lookup powered by OpenStreetMap</footer>
</main>

<div class="modal fade" id="authModal" tabindex="-1" aria-labelledby="authModalTitle" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content text-dark">
      <div class="modal-body text-center p-4">
        <h5 id="authModalTitle">Login required</h5>
        <p>Sign in to search for weather in other cities.</p>
        <a href="login.jsp" class="btn btn-primary">Login</a>
        <a href="register.jsp" class="btn btn-success">Register</a>
      </div>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
let userLoggedIn = <%= (username != null) %>;
const GEO_API = "https://geocoding-api.open-meteo.com/v1/search?count=1&name=";
const WEATHER_API = "https://api.open-meteo.com/v1/forecast";
const AIR_API = "https://air-quality-api.open-meteo.com/v1/air-quality";
let useFahrenheit = false;
let lastWeatherData = null;
let lastLocation = null;

window.addEventListener("DOMContentLoaded", function () {
    if (localStorage.getItem("weatherTheme") === "light") document.body.classList.add("light");
    document.getElementById("cityInput").addEventListener("keydown", function (event) {
        if (event.key === "Enter") restrictedSearch();
    });
    refreshLocation();
});

function restrictedSearch() {
    if (!userLoggedIn) {
        new bootstrap.Modal(document.getElementById("authModal")).show();
        return;
    }
    fetchByCity();
}

async function fetchByCity() {
    const city = document.getElementById("cityInput").value.trim();
    if (!city) {
        document.getElementById("cityInput").focus();
        return;
    }
    showLoading("Finding " + city + "...");
    try {
        const res = await fetch(GEO_API + encodeURIComponent(city));
        if (!res.ok) throw new Error("City lookup failed");
        const geo = await res.json();
        if (!geo.results || !geo.results.length) {
            showError("City not found. Try another city name.");
            return;
        }
        const c = geo.results[0];
        const label = [c.name, c.admin1, c.country].filter(Boolean).filter((v, i, a) => a.indexOf(v) === i).join(", ");
        await loadWeather(c.latitude, c.longitude, label || city);
    } catch (error) {
        console.error(error);
        showError("Unable to search right now. Please try again.");
    }
}

function refreshLocation() {
    if (!navigator.geolocation) {
        showError("Your browser does not support location detection.");
        return;
    }
    showLoading("Detecting your location...");
    navigator.geolocation.getCurrentPosition(async function (pos) {
        const lat = pos.coords.latitude;
        const lon = pos.coords.longitude;
        let cityName = "Your Location";
        try {
            const geoRes = await fetch("https://nominatim.openstreetmap.org/reverse?lat=" +
                encodeURIComponent(lat) + "&lon=" + encodeURIComponent(lon) + "&format=json");
            if (geoRes.ok) {
                const geoData = await geoRes.json();
                const a = geoData.address || {};
                cityName = a.city || a.town || a.village || a.hamlet || a.county || a.state || cityName;
            }
        } catch (e) {
            console.log("Reverse geocoding unavailable; using coordinates.", e);
        }
        document.getElementById("cityInput").value = cityName;
        await loadWeather(lat, lon, cityName);
    }, function (error) {
        console.log("Location permission unavailable", error);
        showError("Location access was denied or unavailable. Allow location access, or sign in to search for a city.");
    }, { enableHighAccuracy: false, timeout: 12000, maximumAge: 300000 });
}

async function loadWeather(lat, lon, label) {
    showLoading("Loading weather for " + label + "...");
    const currentFields = "temperature_2m,relative_humidity_2m,apparent_temperature,is_day,precipitation,rain,showers,snowfall,weather_code,cloud_cover,pressure_msl,surface_pressure,wind_speed_10m,wind_direction_10m,wind_gusts_10m,visibility,dew_point_2m";
    const dailyFields = "weather_code,temperature_2m_max,temperature_2m_min,sunrise,sunset,uv_index_max,precipitation_probability_max";
    const url = WEATHER_API + "?latitude=" + encodeURIComponent(lat) +
        "&longitude=" + encodeURIComponent(lon) +
        "&current=" + currentFields +
        "&daily=" + dailyFields +
        "&timezone=auto&forecast_days=7";
    try {
        const res = await fetch(url);
        if (!res.ok) throw new Error("Weather API returned " + res.status);
        const data = await res.json();
        if (!data.current || !data.daily) throw new Error("Weather data is incomplete");
        lastWeatherData = data;
        lastLocation = { lat: lat, lon: lon, label: label };
        renderWeather(data, label);
        loadAirQuality(lat, lon);
    } catch (error) {
        console.error(error);
        showError("Weather data could not be loaded. Please try again in a moment.");
    }
}

function renderWeather(data, label) {
    const c = data.current;
    const d = data.daily;
    const weather = weatherInfo(c.weather_code, c.is_day);
    document.getElementById("locationName").textContent = label;
    document.getElementById("weatherIcon").textContent = weather.icon;
    document.getElementById("conditionText").textContent = weather.description;
    document.getElementById("currentConditionPill").textContent = weather.description;
    document.getElementById("temperature").innerHTML = formatTemp(c.temperature_2m) + "<sup>°" + (useFahrenheit ? "F" : "C") + "</sup>";
    document.getElementById("feelsLike").textContent = "Feels like " + formatTemp(c.apparent_temperature) + "°" + (useFahrenheit ? "F" : "C");
    document.getElementById("localTime").textContent = "Local time: " + (c.time ? c.time.replace("T", " • ") : "Unavailable");
    document.getElementById("updatedAt").textContent = "Current conditions";
    document.getElementById("timezoneLabel").textContent = data.timezone || "";

    const windDir = compassDirection(c.wind_direction_10m);
    const visibilityKm = Number.isFinite(c.visibility) ? (c.visibility / 1000).toFixed(1) + " km" : "--";
    const details = [
        ["💧", "Humidity", value(c.relative_humidity_2m, "%"), "Relative humidity"],
        ["💨", "Wind", value(c.wind_speed_10m, " km/h"), windDir + " • " + (Number.isFinite(c.wind_direction_10m) ? Math.round(c.wind_direction_10m) + "°" : "--")],
        ["🌬️", "Wind gusts", value(c.wind_gusts_10m, " km/h"), "Maximum gust speed"],
        ["☁️", "Cloud cover", value(c.cloud_cover, "%"), "Cloudiness"],
        ["🧭", "Pressure", value(c.pressure_msl, " hPa"), "Mean sea-level pressure"],
        ["👁️", "Visibility", visibilityKm, "Estimated visibility"],
        ["🌡️", "Dew point", formatTemp(c.dew_point_2m) + "°" + (useFahrenheit ? "F" : "C"), "Moisture in the air"],
        ["🌧️", "Precipitation", value(c.precipitation, " mm"), "Current precipitation"]
    ];
    document.getElementById("detailsGrid").innerHTML = details.map(function (item) {
        return "<div class='glass detail-card'><div class='detail-title'>" + item[0] + " " + item[1] +
            "</div><div class='detail-value'>" + item[2] + "</div><div class='detail-note'>" + item[3] + "</div></div>";
    }).join("");

    renderForecast(d);
    document.getElementById("sunrise").textContent = timeOnly(d.sunrise && d.sunrise[0]);
    document.getElementById("sunset").textContent = timeOnly(d.sunset && d.sunset[0]);
    document.getElementById("uvIndex").textContent = "Today's maximum UV index: " + value(d.uv_index_max && d.uv_index_max[0], "");
}

function renderForecast(daily) {
    const forecast = document.getElementById("forecast");
    forecast.innerHTML = "";
    const count = Math.min((daily.time || []).length, 7);
    for (let i = 0; i < count; i++) {
        const info = weatherInfo(daily.weather_code[i], 1);
        const day = i === 0 ? "Today" : formatDay(daily.time[i]);
        const rain = daily.precipitation_probability_max && daily.precipitation_probability_max[i];
        forecast.innerHTML +=
            "<div class='glass forecast-card'>" +
            "<div class='forecast-day'>" + day + "</div>" +
            "<div class='forecast-icon'>" + info.icon + "</div>" +
            "<div class='forecast-condition'>" + info.description + "</div>" +
            "<div class='forecast-temps'>" + formatTemp(daily.temperature_2m_max[i]) + "° / " + formatTemp(daily.temperature_2m_min[i]) + "°</div>" +
            "<div class='forecast-rain'>💧 " + (rain == null ? "--" : rain + "%") + "</div>" +
            "</div>";
    }
}

async function loadAirQuality(lat, lon) {
    // Clear previous city's AQI while the new request is in progress.
    document.getElementById("aqiValue").textContent = "--";
    document.getElementById("aqiCategory").textContent = "Loading...";
    document.getElementById("airQualityDetails").textContent = "Fetching air quality data...";
    const url = AIR_API + "?latitude=" + encodeURIComponent(lat) +
        "&longitude=" + encodeURIComponent(lon) +
        "&current=us_aqi,pm2_5,pm10&timezone=auto";
    try {
        const res = await fetch(url);
        if (!res.ok) throw new Error("Air quality API returned " + res.status);
        const data = await res.json();
        const a = data.current || {};
        if (!Number.isFinite(a.us_aqi)) throw new Error("AQI unavailable");
        document.getElementById("aqiValue").textContent = Math.round(a.us_aqi);
        document.getElementById("aqiCategory").textContent = aqiCategory(a.us_aqi);
        document.getElementById("airQualityDetails").textContent =
            "PM2.5: " + value(a.pm2_5, " μg/m³") + " • PM10: " + value(a.pm10, " μg/m³");
    } catch (error) {
        console.warn("Air quality unavailable", error);
        document.getElementById("aqiValue").textContent = "--";
        document.getElementById("aqiCategory").textContent = "Unavailable";
        document.getElementById("airQualityDetails").textContent = "Air quality data is not available for this location right now.";
    }
}

function weatherInfo(code, isDay) {
    const day = Number(isDay) === 1;
    const map = {
        0: [day ? "☀️" : "🌙", "Clear sky"],
        1: [day ? "🌤️" : "🌙", "Mainly clear"],
        2: [day ? "⛅" : "☁️", "Partly cloudy"],
        3: ["☁️", "Overcast"],
        45: ["🌫️", "Fog"],
        48: ["🌫️", "Rime fog"],
        51: ["🌦️", "Light drizzle"],
        53: ["🌦️", "Drizzle"],
        55: ["🌧️", "Dense drizzle"],
        56: ["🌧️", "Freezing drizzle"],
        57: ["🌧️", "Freezing drizzle"],
        61: ["🌧️", "Light rain"],
        63: ["🌧️", "Rain"],
        65: ["🌧️", "Heavy rain"],
        66: ["🌧️", "Freezing rain"],
        67: ["🌧️", "Heavy freezing rain"],
        71: ["🌨️", "Light snow"],
        73: ["🌨️", "Snow"],
        75: ["❄️", "Heavy snow"],
        77: ["❄️", "Snow grains"],
        80: ["🌦️", "Rain showers"],
        81: ["🌧️", "Rain showers"],
        82: ["⛈️", "Violent rain showers"],
        85: ["🌨️", "Snow showers"],
        86: ["❄️", "Heavy snow showers"],
        95: ["⛈️", "Thunderstorm"],
        96: ["⛈️", "Thunderstorm with hail"],
        99: ["⛈️", "Thunderstorm with hail"]
    };
    const item = map[Number(code)] || ["🌤️", "Weather conditions"];
    return { icon: item[0], description: item[1] };
}

function formatTemp(valueC) {
    if (valueC === null || valueC === undefined || valueC === "" || !Number.isFinite(Number(valueC))) return "--";
    return Math.round(useFahrenheit ? Number(valueC) * 9 / 5 + 32 : Number(valueC));
}
function toggleUnits() {
    useFahrenheit = !useFahrenheit;
    document.getElementById("unitButton").textContent = useFahrenheit ? "°F / °C" : "°C / °F";
    if (lastWeatherData && lastLocation) renderWeather(lastWeatherData, lastLocation.label);
}
function toggleTheme() {
    document.body.classList.toggle("light");
    localStorage.setItem("weatherTheme", document.body.classList.contains("light") ? "light" : "dark");
}
function value(number, suffix) {
    if (number === null || number === undefined || number === "" || !Number.isFinite(Number(number))) return "--";
    return Number(number).toFixed(Number(number) % 1 === 0 ? 0 : 1) + suffix;
}
function compassDirection(degrees) {
    if (degrees === null || degrees === undefined || degrees === "" || !Number.isFinite(Number(degrees))) return "Direction --";
    return ["N","NE","E","SE","S","SW","W","NW"][Math.round(Number(degrees) / 45) % 8];
}
function formatDay(dateString) {
    if (!dateString) return "--";
    const date = new Date(dateString + "T12:00:00");
    return date.toLocaleDateString(undefined, { weekday: "short" });
}
function timeOnly(dateTime) {
    if (!dateTime) return "--:--";
    return dateTime.split("T")[1] || dateTime;
}
function aqiCategory(aqi) {
    if (aqi <= 50) return "Good";
    if (aqi <= 100) return "Moderate";
    if (aqi <= 150) return "Unhealthy for sensitive groups";
    if (aqi <= 200) return "Unhealthy";
    if (aqi <= 300) return "Very unhealthy";
    return "Hazardous";
}
function showLoading(message) {
    document.getElementById("locationName").textContent = message;
    document.getElementById("weatherIcon").textContent = "🌐";
    document.getElementById("temperature").innerHTML = "--<sup>°" + (useFahrenheit ? "F" : "C") + "</sup>";
    document.getElementById("conditionText").textContent = "Please wait...";
    document.getElementById("feelsLike").textContent = "";
    document.getElementById("forecast").innerHTML = "<div class='glass forecast-card loading'>Loading forecast...</div>";
}
function showError(message) {
    document.getElementById("locationName").textContent = "Weather unavailable";
    document.getElementById("weatherIcon").textContent = "⚠️";
    document.getElementById("temperature").innerHTML = "--<sup>°" + (useFahrenheit ? "F" : "C") + "</sup>";
    document.getElementById("conditionText").textContent = message;
    document.getElementById("feelsLike").textContent = "";
}
</script>
</body>
</html>
