import json
from pathlib import Path

import requests

BASE_URL = "https://trace-logos.ru/logos.json"
ICONS_DIR = Path(__file__).resolve().parent / "icons"
TIMEOUT = 15.0


def make_session() -> requests.Session:
    s = requests.Session()
    adapter = requests.adapters.HTTPAdapter(
        pool_connections=1,
        pool_maxsize=1,
        max_retries=3,
    )
    s.mount("https://", adapter)
    s.mount("http://", adapter)
    s.headers["User-Agent"] = "logo-fetcher/1.0"
    return s


def fetch_bytes(session: requests.Session, url: str) -> bytes:
    resp = session.get(url, timeout=TIMEOUT)
    resp.raise_for_status()
    return resp.content


def main() -> None:
    with make_session() as session:
        data = json.loads(fetch_bytes(session, BASE_URL))
        logos = data.get("logos", [])

        filtered = [
            logo for logo in logos
            if "svg" in logo.get("formats", [])
            and logo.get("categorySlug")
            and logo.get("svgUrl")
            and logo.get("name")
        ]

        for slug in {logo["categorySlug"] for logo in filtered}:
            (ICONS_DIR / slug).mkdir(parents=True, exist_ok=True)

        for logo in filtered:
            out_path = ICONS_DIR / logo["categorySlug"] / f'{logo["name"]}.svg'
            if out_path.exists():
                continue
            try:
                out_path.write_bytes(fetch_bytes(session, logo["svgUrl"]))
                print(f"[success] {logo['name']}")
            except (requests.RequestException, OSError) as e:
                print(f"[skip] {logo['name']}: {e}")


if __name__ == "__main__":
    main()

# TODO: Создайть базу данных и привязать пользователя
# TODO: Подключиться
#? slug - categorySlug
#? name - categoryName
# TODO: Создать таблицу: Categories[id<Integer>, slug<Text>, name<String>] и заполнить
# TODO: Создать таблицу: Icons[id, content<Byte>, name<Text>, description<Text>, id_category<Categories>] и заполнить

# TODO: Разработать защиту от дубликатов в базе данных
# TODO: Попробовать перенести код в потоки используя пакет concurrent.futures
