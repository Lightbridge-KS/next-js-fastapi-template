"""Weather forecast API routes.

Placeholder endpoint returning hard-coded forecast data.
Replace with real data source in production.
"""

from datetime import date, timedelta

from fastapi import APIRouter

router = APIRouter(prefix="/weather", tags=["weather"])


def _generate_forecasts() -> list[dict]:
    """Return mock 5-day forecasts for demo cities."""
    cities = [
        ("Bangkok", 34, "Partly Cloudy"),
        ("Tokyo", 22, "Sunny"),
        ("London", 14, "Rainy"),
        ("New York", 18, "Cloudy"),
        ("Sydney", 26, "Clear"),
    ]
    today = date.today()
    return [
        {
            "city": city,
            "date": (today + timedelta(days=i)).isoformat(),
            "temperature_c": temp + i,
            "condition": cond,
        }
        for i, (city, temp, cond) in enumerate(cities)
    ]


@router.get("")
async def get_weather():
    """Return a list of weather forecasts."""
    return {"forecasts": _generate_forecasts()}
