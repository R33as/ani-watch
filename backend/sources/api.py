import requests
from backend.models import Animes, Episodes, Info

API="https://anilibria.top/api/v1"

def search_anime(name):
    res = requests.get(f"{API}/app/search/releases",
    params={"query": name, "include": "id,name.main"},
    timeout=5,
    )
    if res.status_code == 404:
        raise requests.exceptions.HTTPError
    res.raise_for_status()
    data = res.json()
    return [Animes(id=x["id"],
    title=x["name"]["main"]) for x in data]


def search_episodes(id):
    res = requests.get(f"{API}/anime/releases/{id}",
    params={"include": "episodes.ordinal,episodes.hls_1080,episodes.hls_720,episodes.hls_480"},
    timeout=5,
    )
    if res.status_code == 404:
        raise requests.exceptions.HTTPError
    data = res.json()["episodes"]
    return [Episodes(ordinal=x["ordinal"],
    url=x["hls_1080"] or x["hls_720"] or x["hls_480"]) for x in data]


def search_info(id):
    res = requests.get(f"{API}/anime/releases/{id}",
    params={"include": "name.main,shikimori.rating,year,genres.name,age_rating.label,episodes_total,description"},
    timeout=5,
    )
    if res.status_code == 404:
        raise requests.exceptions.HTTPError
    data = res.json()
    return Info(title=data["name"]["main"],
    rating=data["shikimori"]["rating"],
    year=data["year"],
    genres=", ".join(x["name"] for x in data["genres"]),
    age=data["age_rating"]["label"],
    episodes=data["episodes_total"],
    description=data["description"])