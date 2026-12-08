from dataclasses import dataclass


@dataclass(frozen=True)
class Animes:
    id: int
    title: str


@dataclass(frozen=True)
class Episodes:
    ordinal: str
    url: str