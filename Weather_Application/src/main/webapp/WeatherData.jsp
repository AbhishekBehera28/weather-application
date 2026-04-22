<!DOCTYPE html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>WeatherVista | Atmospheric Intelligence</title>
    <!-- Google Fonts + Font Awesome Icons -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,300;14..32,400;14..32,600;14..32,700;14..32,800&family=Space+Grotesk:wght@400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            width: 100%;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            font-family: 'Inter', sans-serif;
            background: linear-gradient(145deg, #0a0f1e 0%, #0c1222 100%);
            position: relative;
            padding: 1.5rem;
        }

        /* animated background gradient orbs */
        body::before {
            content: "";
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: radial-gradient(circle at 20% 30%, rgba(56, 189, 248, 0.15) 0%, rgba(0, 0, 0, 0) 60%),
                        radial-gradient(circle at 85% 70%, rgba(168, 85, 247, 0.12) 0%, rgba(0, 0, 0, 0) 55%);
            pointer-events: none;
            z-index: 0;
        }

        /* floating abstract shapes */
        .floating-bg {
            position: fixed;
            width: 100%;
            height: 100%;
            overflow: hidden;
            z-index: 0;
        }
        .floating-bg span {
            position: absolute;
            background: rgba(255, 255, 255, 0.02);
            backdrop-filter: blur(40px);
            border-radius: 60% 40% 70% 30% / 40% 55% 45% 60%;
            width: 350px;
            height: 260px;
            bottom: -80px;
            left: -120px;
            animation: slowFloat 30s infinite alternate ease-in-out;
        }
        .floating-bg span:nth-child(2) {
            width: 500px;
            height: 380px;
            top: 20%;
            right: -150px;
            left: auto;
            animation-duration: 38s;
            background: rgba(139, 92, 246, 0.03);
        }
        @keyframes slowFloat {
            0% { transform: translateX(0px) translateY(0px) rotate(0deg); }
            100% { transform: translateX(50px) translateY(-35px) rotate(8deg); }
        }

        /* main weather card - glassmorphism premium */
        .weather-glass-card {
            position: relative;
            z-index: 20;
            width: 100%;
            max-width: 520px;
            background: rgba(15, 25, 45, 0.55);
            backdrop-filter: blur(20px);
            border-radius: 2.5rem;
            border: 1px solid rgba(255, 255, 255, 0.2);
            box-shadow: 0 30px 55px -20px rgba(0, 0, 0, 0.6), 0 0 0 1px rgba(255, 255, 255, 0.06) inset;
            transition: transform 0.35s ease, box-shadow 0.3s;
        }

        .weather-glass-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 40px 65px -18px rgba(0, 0, 0, 0.7);
            border-color: rgba(56, 189, 248, 0.4);
        }

        .card-inner {
            padding: 2rem 1.8rem 2.2rem;
        }

        /* header area with location & subtle tag */
        .weather-header {
            text-align: center;
            margin-bottom: 1.5rem;
        }
        .location-badge {
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            background: rgba(56, 189, 248, 0.15);
            padding: 0.4rem 1.2rem;
            border-radius: 3rem;
            border: 1px solid rgba(56, 189, 248, 0.3);
            margin-bottom: 1rem;
        }
        .location-badge i {
            color: #38bdf8;
            font-size: 0.85rem;
        }
        .location-badge span {
            font-size: 0.85rem;
            font-weight: 500;
            color: #b9e2ff;
            letter-spacing: 0.5px;
        }
        .city-name {
            font-size: 2.4rem;
            font-weight: 800;
            background: linear-gradient(135deg, #ffffff, #bae6fd);
            background-clip: text;
            -webkit-background-clip: text;
            color: transparent;
            letter-spacing: -0.5px;
            margin-top: 0.2rem;
        }
        .date-text {
            color: #94a3b8;
            font-size: 0.85rem;
            margin-top: 0.4rem;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
        }
        .date-text i {
            font-size: 0.7rem;
            color: #5dade2;
        }

        /* temperature & icon area (modern circular) */
        .temp-master {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 1.8rem;
            margin: 1.8rem 0;
            flex-wrap: wrap;
        }
        .weather-icon-box {
            background: rgba(56, 189, 248, 0.08);
            border-radius: 3rem;
            padding: 0.8rem;
            backdrop-filter: blur(4px);
            border: 1px solid rgba(255, 255, 255, 0.1);
        }
        .weather-icon-box img {
            max-height: 85px;
            width: auto;
            filter: drop-shadow(0 8px 12px rgba(0, 0, 0, 0.2));
        }
        .temp-value {
            text-align: center;
        }
        .temp-value h2 {
            font-size: 4rem;
            font-weight: 800;
            background: linear-gradient(145deg, #f1f5f9, #cbd5e1);
            background-clip: text;
            -webkit-background-clip: text;
            color: transparent;
            letter-spacing: -2px;
        }
        .temp-value .celsius-unit {
            font-size: 1.4rem;
            font-weight: 600;
            color: #94a3b8;
        }

        /* weather description chip */
        .desc-chip {
            text-align: center;
            margin: 1rem 0 1.5rem;
        }
        .desc-chip span {
            background: rgba(100, 116, 139, 0.3);
            padding: 0.5rem 1.5rem;
            border-radius: 3rem;
            font-size: 0.9rem;
            font-weight: 500;
            color: #cbd5e6;
            backdrop-filter: blur(5px);
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }
        .desc-chip i {
            color: #60a5fa;
        }

        /* stats row (humidity + wind) */
        .stats-row {
            display: flex;
            justify-content: space-between;
            gap: 1.2rem;
            margin-top: 1.8rem;
        }
        .stat-card {
            flex: 1;
            background: rgba(255, 255, 255, 0.03);
            backdrop-filter: blur(6px);
            border-radius: 1.5rem;
            padding: 1rem 0.8rem;
            text-align: center;
            border: 1px solid rgba(255, 255, 255, 0.08);
            transition: all 0.2s;
        }
        .stat-card:hover {
            background: rgba(56, 189, 248, 0.08);
            border-color: rgba(56, 189, 248, 0.3);
            transform: translateY(-3px);
        }
        .stat-card img {
            max-height: 40px;
            margin-bottom: 0.6rem;
            opacity: 0.9;
        }
        .stat-card span {
            font-size: 0.7rem;
            font-weight: 500;
            color: #8ca3c0;
            letter-spacing: 0.5px;
            display: block;
        }
        .stat-card h2 {
            font-size: 1.8rem;
            font-weight: 700;
            color: #e2e8f0;
            margin-top: 0.3rem;
        }
        .stat-card .unit-sub {
            font-size: 0.7rem;
            font-weight: 400;
            color: #7f95b5;
        }

        /* subtle extra detail */
        .weather-footnote {
            margin-top: 1.8rem;
            text-align: center;
            font-size: 0.65rem;
            color: #6a7c9e;
            display: flex;
            justify-content: center;
            gap: 1.2rem;
            border-top: 1px dashed rgba(255, 255, 255, 0.08);
            padding-top: 1rem;
        }

        /* responsive adjustments */
        @media (max-width: 550px) {
            .card-inner {
                padding: 1.5rem 1.2rem 1.8rem;
            }
            .city-name {
                font-size: 1.8rem;
            }
            .temp-master {
                gap: 1rem;
            }
            .temp-value h2 {
                font-size: 3rem;
            }
            .weather-icon-box img {
                max-height: 65px;
            }
            .stat-card h2 {
                font-size: 1.4rem;
            }
            .stats-row {
                gap: 0.8rem;
            }
        }

        @media (max-width: 420px) {
            .stats-row {
                flex-direction: column;
                gap: 0.8rem;
            }
            .stat-card {
                display: flex;
                align-items: center;
                justify-content: space-between;
                padding: 0.8rem 1.2rem;
                text-align: left;
                gap: 1rem;
            }
            .stat-card img {
                margin-bottom: 0;
            }
            .stat-card h2 {
                margin-top: 0;
            }
            .stat-card div {
                flex: 1;
                text-align: right;
            }
            .temp-master {
                flex-direction: column;
            }
        }

        /* pulse animation on card border */
        @keyframes softGlow {
            0% { box-shadow: 0 0 0 0 rgba(56, 189, 248, 0.1);}
            100% { box-shadow: 0 0 0 8px rgba(56, 189, 248, 0);}
        }
        .weather-glass-card {
            animation: softGlow 2.5s infinite;
        }
    </style>
</head>
<body>

<div class="floating-bg">
    <span></span>
    <span></span>
</div>

<%
    // Fetching attributes from backend (same as original)
    String date = (String) request.getAttribute("Date");
    Integer tempObj = (Integer) request.getAttribute("Temperature");
    Integer humidityObj = (Integer) request.getAttribute("Humidity");
    Integer windObj = (Integer) request.getAttribute("WindSpeed");
    String todayWeather = (String) request.getAttribute("TodayWeather");
    String city = (String) request.getAttribute("city");
    
    // default fallback in case attributes are null (avoid errors)
    if (tempObj == null) tempObj = 0;
    if (humidityObj == null) humidityObj = 0;
    if (windObj == null) windObj = 0;
    if (todayWeather == null) todayWeather = "clear sky";
    if (city == null) city = "Unknown";
    
    int temperature = tempObj;
    int humidity = humidityObj;
    int windSpeed = windObj;
    String location = city.toUpperCase();
%>

<% 
    // Weather icon mapping (same logic but with fallback)
    String weatherIcon;
    String weatherLower = todayWeather.toLowerCase();
    switch (weatherLower) {
        case "broken clouds":
        case "clouds":
            weatherIcon = "image/Clouds.png";
            break;
        case "overcast clouds":
            weatherIcon = "image/overCastCloud.png";
            break;
        case "scattered clouds":
            weatherIcon = "image/scatted2.png";
            break;
        case "few clouds":
            weatherIcon = "image/scatted.png";
            break;
        case "clear sky":
            weatherIcon = "image/sun.png";
            break;
        case "rain":
        case "light rain":
            weatherIcon = "image/lightRain.png";
            break;
        case "mist":
        case "haze":
            weatherIcon = "image/mist.png";
            break;
        case "snow":
            weatherIcon = "image/snow.png";
            break;
        default:
            weatherIcon = "image/default.png";
            break;
    }
%>

<div class="weather-glass-card">
    <div class="card-inner">
        <!-- header with location and date -->
        <div class="weather-header">
            <div class="location-badge">
                <i class="fas fa-map-pin"></i>
                <span>LIVE WEATHER</span>
            </div>
            <div class="city-name">
                <%= location %>
            </div>
            <div class="date-text">
                <i class="far fa-calendar-alt"></i> <%= date != null ? date : "Today" %>
            </div>
        </div>

        <!-- temperature  -->
        <div class="temp-master">
            <div class="weather-icon-box">
                <img alt="weather condition" src="<%= weatherIcon %>">
            </div>
            <div class="temp-value">
                <h2><%= temperature %>°C</h2>
            </div>
        </div>

        <div class="desc-chip">
            <span><i class="fas fa-cloud-sun"></i> <%= todayWeather %></span>
        </div>

        <div class="stats-row">
            <div class="stat-card">
                <img src="image/thermometer.png" alt="Humidity icon">
                <div>
                    <span>HUMIDITY</span>
                    <h2><%= humidity %>%</h2>
                </div>
            </div>
            <div class="stat-card">
                <img src="image/wind.png" alt="Wind icon">
                <div>
                    <span>WIND SPEED</span>
                    <h2><%= windSpeed %> <span class="unit-sub">km/h</span></h2>
                </div>
            </div>
        </div>

      
        <div class="weather-footnote">
            <span><i class="fas fa-microchip"></i> real-time sensor data</span>
            <span><i class="fas fa-chart-line"></i> atmospheric pressure stable</span>
        </div>
    </div>
</div>

</body>
</html>