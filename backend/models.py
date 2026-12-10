from dataclasses import dataclass


@dataclass(frozen=True)
class Animes:
    id: int
    title: str


@dataclass(frozen=True)
class Episodes:
    ordinal: str
    url: str


@dataclass(frozen=True)
class Info:
    title: str
    rating: float
    year: int
    genres: str
    age: str
    episodes: int
    description: str