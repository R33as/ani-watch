import requests
from backend.models import Animes, Episodes

API="https://anilibria.top/api/v1"

def search_anime(name):
    res = requests.get(f"{API}/app/search/releases",
    params={"query": name},
    timeout=5,)
    if res.status_code == 404:
        raise requests.exceptions.HTTPError
    res.raise_for_status()
    return [Animes(id=x["id"],title=x["name"]["main"]) for x in res.json()]


def search_episodes(id):
    res = requests.get(f"{API}/anime/releases/{id}",
    timeout=5,)
    if res.status_code == 404:
        raise requests.exceptions.HTTPError
    return [Episodes(ordinal=x["ordinal"],
        url=x["hls_1080"] or x["hls_720"] or x["hls_480"]) for x in res.json()["episodes"]]