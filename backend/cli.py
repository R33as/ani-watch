import sys
import requests
from backend.sources.api import search_anime, search_episodes, search_info


command, value = sys.argv[1], sys.argv[2]

try:
    if command == "search_anime":
        for i in search_anime(value):
            print(f"{i.id}\t{i.title}")
    elif command == "search_episodes":
        for i in search_episodes(value):
            print(f"{i.ordinal}\t{i.url}")
    elif command == "search_info":
        i = search_info(value)
        print(f"{i.title}\t{i.rating}\t{i.year}\t{i.genres}\t{i.age}\t{i.episodes}\t{i.description}")
except requests.exceptions.HTTPError:
    print("Ничего не найдено", file=sys.stderr)
    sys.exit(1)
except (requests.RequestException, KeyError, TypeError):
    print("Что-то пошло не так", file=sys.stderr)
    sys.exit(1)