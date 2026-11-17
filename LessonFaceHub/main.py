import requests
import os
from pathlib import Path
from easydetect import Detector


class RequestFuncs:
    def __init__(self):
        self.name_tmp = 'tmp'
        self.current_path = Path(__file__).resolve().parent
        self.model = Detector("ed-s")
        self.count = 10
        os.makedirs(self.current_path / self.name_tmp, exist_ok=True)

    def __get_response(self):
        for index in range(self.count):
            yield index, requests.get(f'https://avatars.githubusercontent.com/u/{index}')

    def __check_person(self, path: str):
        result = self.model(path, conf=0.5)[0]
        return result.names[int(result.boxes.cls[0])] == 'person'

    def __define_person(self):
        folder = Path(self.current_path / self.name_tmp)

        for path in [str(p) for p in folder.iterdir() if p.is_file()]:

            if not self.__check_person(path):
                os.remove(path)

    def __download_image(self):
        for index, response in self.__get_response():
            if response.status_code != 200:
                continue

            path_image = self.current_path / self.name_tmp / f'{index}.jpg'
            with open(path_image, 'wb') as file:
                file.write(response.content)

    def start(self):
        self.__download_image()
        self.__define_person()

if __name__ == '__main__':
    req = RequestFuncs()
    req.start()
